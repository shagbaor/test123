import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/catalog/models/catalog_state.dart';
import 'package:vorapicks/features/catalog/repo/catalog_repo.dart';

final catalogProvider = StateNotifierProvider.family<CatalogNotifier, CatalogState, String>((
  ref,
  productId,
) {
  ref.watch(appAuthStateProvider.select((value) => value.status));
  return CatalogNotifier(locator<CatalogRepository>(), ref, productId);
});

class CatalogNotifier extends AuthBoundNotifier<CatalogState> {
  CatalogNotifier(this._repo, Ref ref, this.productId) : super(ref, const CatalogState()) {
    initialize();
  }

  final CatalogRepository _repo;
  final String productId;

  @override
  Future<void> onAuthenticated() async {
    loadProduct(productId);
  }

  Future<void> loadProduct(String productId) async {
    state = const CatalogState(isLoading: true);
    final result = await _repo.getProduct(productId: productId);
    if (result.success) {
      state = state.copyWith(isLoading: false, product: result.data);
    } else {
      state = CatalogState(
        error: result.error?.message ?? 'Failed to load product',
      );
    }
  }

  void selectImage(int index) {
    state = state.copyWith(selectedImageIndex: index);
  }

  void incrementQuantity() {
    final max = state.product?.stockCount ?? 1;
    if (state.quantity < max) {
      state = state.copyWith(quantity: state.quantity + 1);
    }
  }

  void decrementQuantity() {
    if (state.quantity > 1) {
      state = state.copyWith(quantity: state.quantity - 1);
    }
  }

  void selectTab(ProductTab tab) {
    state = state.copyWith(selectedTab: tab);
  }

  Future<void> toggleFavorite() async {
    final product = state.product;
    if (product == null) return;

    // Optimistic update.
    state = state.copyWith(
      product: product.copyWith(isFavorite: !product.isFavorite),
    );

    final result = await _repo.toggleFavorite(productId: product.id);
    if (result.failure) {
      // Revert on failure.
      state = state.copyWith(
        product: state.product?.copyWith(isFavorite: product.isFavorite),
      );
    }
  }

  Future<bool> addToCart() async {
    final product = state.product;
    if (product == null) return false;

    state = state.copyWith(isAddingToCart: true);
    final result = await _repo.addToCart(
      productId: product.id,
      quantity: state.quantity,
    );
    if (result.success) {
      state = state.copyWith(
        isAddingToCart: false,
        addToCartSuccess: true,
        quantity: 1,
      );
    } else {
      state = state.copyWith(
        isAddingToCart: false,
        addToCartSuccess: false,
      );
    }
    return result.success;
  }

  void resetAddToCartSuccess() {
    state = state.copyWith(addToCartSuccess: false);
  }
}
