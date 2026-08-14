import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:coffee_shop_app/src/features/catalog/data/catalog_repository.dart';
import 'package:coffee_shop_app/src/features/catalog/data/dto/catalog_dto.dart';
import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';
import 'package:coffee_shop_app/src/utils/dio_client.dart';

part 'api_catalog_repository.g.dart';

class ApiCatalogRepository implements CatalogRepository {
  ApiCatalogRepository(this._dio);

  final Dio _dio;

  static const _categoriesPath = '/categories';
  static const _productsPath = '/products';

  @override
  Future<List<CategoryModel>> fetchCategories() async {
    final response = await _dio.get(_categoriesPath);
    return (response.data as List)
        .map((e) => CategoryDto.fromJson(e as Map<String, dynamic>).toDomain())
        .toList();
  }

  @override
  Future<List<ProductModel>> fetchProducts() async {
    final response = await _dio.get(_productsPath);
    return (response.data as List)
        .map((e) => ProductDto.fromJson(e as Map<String, dynamic>).toDomain())
        .toList();
  }

  @override
  Future<ProductModel> fetchProductDetail(String productId) async {
    final response = await _dio.get('$_productsPath/$productId');
    return ProductDetailDto.fromJson(response.data as Map<String, dynamic>)
        .toDomain();
  }
}

@Riverpod(keepAlive: true)
CatalogRepository catalogRepository(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return ApiCatalogRepository(dio);
}
