import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:coffee_shop_app/src/features/catalog/data/api_catalog_repository.dart';
import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';

part 'catalog_providers.g.dart';

@Riverpod(keepAlive: true)
Future<List<CategoryModel>> categories(Ref ref) {
  return ref.watch(catalogRepositoryProvider).fetchCategories();
}

@Riverpod(keepAlive: true)
Future<List<ProductModel>> products(Ref ref) {
  return ref.watch(catalogRepositoryProvider).fetchProducts();
}

@Riverpod(keepAlive: true)
Future<ProductModel> productDetail(Ref ref, String productId) {
  return ref.watch(catalogRepositoryProvider).fetchProductDetail(productId);
}
