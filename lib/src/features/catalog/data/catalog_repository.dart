import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';

abstract class CatalogRepository {
  Future<List<CategoryModel>> fetchCategories();
  Future<List<ProductModel>> fetchProducts();
  Future<ProductModel> fetchProductDetail(String productId);
}
