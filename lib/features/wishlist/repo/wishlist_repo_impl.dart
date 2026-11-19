import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/catalog/models/product.dart';
import 'package:vorapicks/features/catalog/repo/catalog_repo.dart';
import 'package:vorapicks/features/wishlist/repo/wishlist_repo.dart';

@LazySingleton(as: WishlistRepository)
class WishlistRepositoryImpl with BaseRepository implements WishlistRepository {
  WishlistRepositoryImpl(this._catalogRepo);

  final CatalogRepository _catalogRepo;

  @override
  Future<ApiResponse<List<Product>>> getWishlistProducts() {
    return guard(() async {
      final result = await _catalogRepo.getProducts();
      if (result.failure) {
        throw Exception(result.error?.message ?? 'Failed to load wishlist products');
      }
      final allProducts = result.data ?? const [];
      return allProducts.where((p) => p.isFavorite).toList();
    });
  }
}
