import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/catalog/models/category.dart';
import 'package:vorapicks/features/catalog/models/product.dart';

abstract class CatalogRepository {
  Future<ApiResponse<Product>> getProduct({required String productId});
  Future<ApiResponse<void>> toggleFavorite({required String productId});
  Future<ApiResponse<void>> addToCart({
    required String productId,
    required int quantity,
  });
  Future<ApiResponse<List<Product>>> getProducts({String? categoryId});
  Future<ApiResponse<List<Category>>> getCategories();
}
