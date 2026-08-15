import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:coffee_shop_app/src/features/catalog/application/catalog_providers.dart';
import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';

part 'product_customization_controller.freezed.dart';
part 'product_customization_controller.g.dart';

@freezed
class ProductCustomizationState with _$ProductCustomizationState {
  const factory ProductCustomizationState({
    required ProductModel product,
    required List<ModifierGroupModel> sortedGroups,
    @Default({}) Map<String, int> selectionCounts,
    @Default(1) int quantity,
    @Default(0) int revealedCount,
    String? expandedGroupId,
  }) = _ProductCustomizationState;
}

/// Sorts a product's modifier groups (and each group's options) by
/// `sortOrder` — the API response order isn't guaranteed.
List<ModifierGroupModel> sortedModifierGroups(ProductModel product) {
  final groups = [...product.modifierGroups]
    ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  return [
    for (final group in groups)
      group.copyWith(
        options: [...group.options]
          ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder)),
      ),
  ];
}

/// A group requiring exactly one choice (and no per-option quantity) is
/// simple enough to auto-advance the instant an option is picked, instead
/// of waiting for an explicit "Continue" tap.
bool isAutoAdvanceGroup(ModifierGroupModel group) =>
    group.minSelect == 1 && group.maxSelect == 1 && !group.allowQuantity;

bool isGroupValid(
  ModifierGroupModel group,
  Map<String, int> selectionCounts,
) {
  final distinctSelected =
      group.options.where((o) => (selectionCounts[o.id] ?? 0) > 0).length;
  if (distinctSelected < group.minSelect) return false;
  final maxSelect = group.maxSelect;
  if (maxSelect != null && distinctSelected > maxSelect) return false;
  return true;
}

bool areAllGroupsValid(
  ProductModel product,
  Map<String, int> selectionCounts,
) =>
    product.modifierGroups.every((g) => isGroupValid(g, selectionCounts));

int unitPriceCents(ProductModel product, Map<String, int> selectionCounts) {
  var price = product.basePrice;
  for (final group in product.modifierGroups) {
    for (final option in group.options) {
      price += option.priceDelta * (selectionCounts[option.id] ?? 0);
    }
  }
  return price;
}

List<String> flattenSelectedOptionIds(Map<String, int> selectionCounts) {
  final ids = <String>[];
  selectionCounts.forEach((id, count) {
    for (var i = 0; i < count; i++) {
      ids.add(id);
    }
  });
  return ids;
}

/// Drives the step-by-step product customization wizard: fetches the
/// product once, then tracks which modifier groups have been revealed so
/// far, which one is currently expanded, the per-option selection counts,
/// and the line quantity. Scoped per product (auto-disposed when the
/// customization screen for that product is popped, so reopening a product
/// later starts the wizard fresh).
///
/// The product fetch uses `ref.read(productDetailProvider(productId).future)`
/// — a one-time, non-reactive read — rather than `ref.watch`, so this
/// `build()` runs exactly once per provider lifetime and never gets
/// silently re-run (resetting all wizard progress) if `productDetailProvider`
/// happens to re-emit later.
@riverpod
class ProductCustomizationController extends _$ProductCustomizationController {
  @override
  Future<ProductCustomizationState> build(String productId) async {
    final product =
        await ref.read(productDetailProvider(productId).future);
    final sortedGroups = sortedModifierGroups(product);
    return ProductCustomizationState(
      product: product,
      sortedGroups: sortedGroups,
      revealedCount: sortedGroups.isEmpty ? 0 : 1,
      expandedGroupId: sortedGroups.isEmpty ? null : sortedGroups.first.id,
    );
  }

  void setQuantity(int quantity) {
    final current = state.valueOrNull;
    if (current == null || quantity < 1) return;
    state = AsyncData(current.copyWith(quantity: quantity));
  }

  void setOptionCount(
    ModifierGroupModel group,
    String optionId,
    int count,
  ) {
    final current = state.valueOrNull;
    if (current == null) return;
    final counts = {...current.selectionCounts, optionId: count};
    var next = current.copyWith(selectionCounts: counts);
    if (isAutoAdvanceGroup(group) && isGroupValid(group, counts)) {
      next = _advance(next, group);
    }
    state = AsyncData(next);
  }

  void continueFromGroup(ModifierGroupModel group) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(_advance(current, group));
  }

  /// Toggles a step open/closed. Only ever wired to headers of steps that
  /// have already been revealed (index < `revealedCount`).
  void toggleExpanded(String groupId) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        expandedGroupId: current.expandedGroupId == groupId ? null : groupId,
      ),
    );
  }

  ProductCustomizationState _advance(
    ProductCustomizationState current,
    ModifierGroupModel group,
  ) {
    final sortedGroups = current.sortedGroups;
    final idx = sortedGroups.indexWhere((g) => g.id == group.id);
    if (idx != current.revealedCount - 1) {
      // Editing an earlier, already-completed step — just collapse it.
      return current.copyWith(expandedGroupId: null);
    }
    if (current.revealedCount < sortedGroups.length) {
      final nextIndex = current.revealedCount;
      return current.copyWith(
        revealedCount: current.revealedCount + 1,
        expandedGroupId: sortedGroups[nextIndex].id,
      );
    }
    // That was the last group — settle fully collapsed.
    return current.copyWith(expandedGroupId: null);
  }
}
