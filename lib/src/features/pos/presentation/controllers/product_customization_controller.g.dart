// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_customization_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$productCustomizationControllerHash() =>
    r'8337d52cca0944e4b473a622f1b66a6aa602a053';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$ProductCustomizationController
    extends BuildlessAutoDisposeAsyncNotifier<ProductCustomizationState> {
  late final String productId;

  FutureOr<ProductCustomizationState> build(
    String productId,
  );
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
///
/// Copied from [ProductCustomizationController].
@ProviderFor(ProductCustomizationController)
const productCustomizationControllerProvider =
    ProductCustomizationControllerFamily();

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
///
/// Copied from [ProductCustomizationController].
class ProductCustomizationControllerFamily
    extends Family<AsyncValue<ProductCustomizationState>> {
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
  ///
  /// Copied from [ProductCustomizationController].
  const ProductCustomizationControllerFamily();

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
  ///
  /// Copied from [ProductCustomizationController].
  ProductCustomizationControllerProvider call(
    String productId,
  ) {
    return ProductCustomizationControllerProvider(
      productId,
    );
  }

  @override
  ProductCustomizationControllerProvider getProviderOverride(
    covariant ProductCustomizationControllerProvider provider,
  ) {
    return call(
      provider.productId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'productCustomizationControllerProvider';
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
///
/// Copied from [ProductCustomizationController].
class ProductCustomizationControllerProvider
    extends AutoDisposeAsyncNotifierProviderImpl<ProductCustomizationController,
        ProductCustomizationState> {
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
  ///
  /// Copied from [ProductCustomizationController].
  ProductCustomizationControllerProvider(
    String productId,
  ) : this._internal(
          () => ProductCustomizationController()..productId = productId,
          from: productCustomizationControllerProvider,
          name: r'productCustomizationControllerProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$productCustomizationControllerHash,
          dependencies: ProductCustomizationControllerFamily._dependencies,
          allTransitiveDependencies:
              ProductCustomizationControllerFamily._allTransitiveDependencies,
          productId: productId,
        );

  ProductCustomizationControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.productId,
  }) : super.internal();

  final String productId;

  @override
  FutureOr<ProductCustomizationState> runNotifierBuild(
    covariant ProductCustomizationController notifier,
  ) {
    return notifier.build(
      productId,
    );
  }

  @override
  Override overrideWith(ProductCustomizationController Function() create) {
    return ProviderOverride(
      origin: this,
      override: ProductCustomizationControllerProvider._internal(
        () => create()..productId = productId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        productId: productId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<ProductCustomizationController,
      ProductCustomizationState> createElement() {
    return _ProductCustomizationControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ProductCustomizationControllerProvider &&
        other.productId == productId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, productId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ProductCustomizationControllerRef
    on AutoDisposeAsyncNotifierProviderRef<ProductCustomizationState> {
  /// The parameter `productId` of this provider.
  String get productId;
}

class _ProductCustomizationControllerProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<
        ProductCustomizationController,
        ProductCustomizationState> with ProductCustomizationControllerRef {
  _ProductCustomizationControllerProviderElement(super.provider);

  @override
  String get productId =>
      (origin as ProductCustomizationControllerProvider).productId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
