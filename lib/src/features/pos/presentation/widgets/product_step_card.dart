import 'package:flutter/material.dart';
import 'package:coffee_shop_app/src/common_widgets/primary_button.dart';
import 'package:coffee_shop_app/src/constants/app_colors.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';
import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';
import 'package:coffee_shop_app/src/features/pos/presentation/controllers/product_customization_controller.dart';
import 'package:coffee_shop_app/src/utils/currency_utils.dart';

/// One accordion "step" in the product customization wizard: a modifier
/// group's header (with a collapsed summary of the current selection) plus
/// its expanded, editable option list. Purely presentational — all state
/// lives in [ProductCustomizationController]; this widget just renders it
/// and reports taps back via callbacks.
class ProductStepCard extends StatelessWidget {
  const ProductStepCard({
    super.key,
    required this.group,
    required this.stepNumber,
    required this.selectionCounts,
    required this.isExpanded,
    required this.isValid,
    required this.onHeaderTap,
    required this.onOptionCountChanged,
    required this.onContinue,
  });

  final ModifierGroupModel group;
  final int stepNumber;
  final Map<String, int> selectionCounts;
  final bool isExpanded;
  final bool isValid;
  final VoidCallback onHeaderTap;
  final void Function(String optionId, int count) onOptionCountChanged;
  final VoidCallback onContinue;

  String get _requirementLabel {
    final maxSelect = group.maxSelect;
    if (group.minSelect == 0 && maxSelect == null) return 'Optional';
    if (maxSelect == group.minSelect) return 'Choose ${group.minSelect}';
    if (maxSelect == null) return 'Choose at least ${group.minSelect}';
    return 'Choose ${group.minSelect}-$maxSelect';
  }

  String get _collapsedSummary {
    final selected = group.options
        .where((o) => (selectionCounts[o.id] ?? 0) > 0)
        .map((o) {
      final count = selectionCounts[o.id] ?? 0;
      final qty = group.allowQuantity && count > 1 ? '${count}x ' : '';
      return '$qty${o.name}';
    }).toList();
    return selected.isEmpty ? 'Tap to choose' : selected.join(', ');
  }

  @override
  Widget build(BuildContext context) {
    final showContinueButton = !isAutoAdvanceGroup(group);

    return Container(
      margin: const EdgeInsets.only(bottom: Sizes.p12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isExpanded ? AppColor.coffeeOrange : AppColor.lightGrey,
          width: isExpanded ? 2 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: onHeaderTap,
            child: Padding(
              padding: const EdgeInsets.all(Sizes.p16),
              child: Row(
                children: [
                  _StepBadge(stepNumber: stepNumber, isValid: isValid),
                  gapW12,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${group.name} · $_requirementLabel',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        if (!isExpanded) ...[
                          gapH4,
                          Text(
                            _collapsedSummary,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: AppColor.grey),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(Icons.expand_more),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 200),
            crossFadeState:
                isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(
                Sizes.p16,
                0,
                Sizes.p16,
                Sizes.p16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final option in group.options)
                    Padding(
                      padding: const EdgeInsets.only(bottom: Sizes.p8),
                      child: _OptionTile(
                        name: option.name,
                        priceDelta: option.priceDelta,
                        count: selectionCounts[option.id] ?? 0,
                        allowQuantity: group.allowQuantity,
                        onTap: () {
                          final currentCount = selectionCounts[option.id] ?? 0;
                          if (group.allowQuantity) {
                            onOptionCountChanged(option.id, currentCount + 1);
                            return;
                          }
                          if (isAutoAdvanceGroup(group)) {
                            onOptionCountChanged(option.id, 1);
                            return;
                          }
                          final maxSelect = group.maxSelect;
                          final distinctSelected = group.options
                              .where((o) => (selectionCounts[o.id] ?? 0) > 0)
                              .length;
                          final canEnable = currentCount > 0 ||
                              maxSelect == null ||
                              distinctSelected < maxSelect;
                          if (!canEnable) return;
                          onOptionCountChanged(
                            option.id,
                            currentCount > 0 ? 0 : 1,
                          );
                        },
                        onDecrement: group.allowQuantity && current(option) > 0
                            ? () => onOptionCountChanged(
                                  option.id,
                                  current(option) - 1,
                                )
                            : null,
                      ),
                    ),
                  if (showContinueButton) ...[
                    gapH8,
                    PrimaryButton(
                      text: 'Continue',
                      backgroundColor: AppColor.coffeeOrange,
                      foregroundColor: AppColor.coffeeEspresso,
                      isSizedFullWidth: true,
                      height: Sizes.p48,
                      onPressed: isValid ? onContinue : null,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  int current(ModifierOptionModel option) => selectionCounts[option.id] ?? 0;
}

class _StepBadge extends StatelessWidget {
  const _StepBadge({required this.stepNumber, required this.isValid});

  final int stepNumber;
  final bool isValid;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isValid ? AppColor.coffeeOrange : AppColor.lightGrey,
      ),
      alignment: Alignment.center,
      child: isValid
          ? const Icon(Icons.check, size: 16, color: AppColor.coffeeEspresso)
          : Text(
              '$stepNumber',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColor.grey,
              ),
            ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.name,
    required this.priceDelta,
    required this.count,
    required this.allowQuantity,
    required this.onTap,
    required this.onDecrement,
  });

  final String name;
  final int priceDelta;
  final int count;
  final bool allowQuantity;
  final VoidCallback onTap;
  final VoidCallback? onDecrement;

  @override
  Widget build(BuildContext context) {
    final selected = count > 0;
    final priceLabel = priceDelta == 0 ? '' : ' (+${formatCents(priceDelta)})';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      decoration: BoxDecoration(
        color: selected
            ? AppColor.coffeeOrange.withValues(alpha: 0.15)
            : Colors.transparent,
        border: Border.all(
          color: selected ? AppColor.coffeeOrange : AppColor.lightGrey,
          width: selected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Sizes.p12,
            vertical: Sizes.p8,
          ),
          child: Row(
            children: [
              if (!allowQuantity)
                Icon(
                  selected ? Icons.check_circle : Icons.circle_outlined,
                  color: selected ? AppColor.coffeeOrange : AppColor.grey,
                ),
              if (!allowQuantity) gapW12,
              Expanded(
                child: Text('$name$priceLabel'),
              ),
              if (allowQuantity) ...[
                IconButton(
                  onPressed: onDecrement,
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                Text('$count'),
                IconButton(
                  onPressed: onTap,
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
