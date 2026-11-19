import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/catalog/models/product.dart';
import 'package:vorapicks/features/catalog/repo/catalog_repo.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/home_notifier.dart';
import 'package:vorapicks/features/wishlist/models/wishlist_state.dart';
import 'package:vorapicks/features/wishlist/repo/wishlist_repo.dart';

final AutoDisposeStateNotifierProvider<WishlistNotifier, WishlistState>
    wishlistProvider = StateNotifierProvider.autoDispose<WishlistNotifier,
        WishlistState>((ref) {
  ref.watch(appAuthStateProvider.select((value) => value.status));
  return WishlistNotifier(
    locator<WishlistRepository>(),
    locator<CatalogRepository>(),
    ref,
  );
});

class WishlistNotifier extends AuthBoundNotifier<WishlistState> {
  WishlistNotifier(this._repo, this._catalogRepo, Ref ref)
      : super(ref, const WishlistState()) {
    initialize();
  }

  final WishlistRepository _repo;
  final CatalogRepository _catalogRepo;

  @override
  Future<void> onAuthenticated() async {
    await refresh();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getWishlistProducts();
    state = state.copyWith(
      isLoading: false,
      products: result.data ?? const <Product>[],
      error: result.error?.message,
    );
  }

  Future<void> toggleFavorite(String productId) async {
    // Optimistically remove from local wishlist state
    final previousProducts = state.products;
    state = state.copyWith(
      products: state.products.where((p) => p.id != productId).toList(),
    );

    final result = await _catalogRepo.toggleFavorite(productId: productId);
    if (result.success) {
      // Invalidate homeProvider to ensure it has fresh favorite states when user returns home
      ref.invalidate(homeProvider);
    } else {
      // Revert if API call fails
      state = state.copyWith(products: previousProducts);
    }
  }
}
