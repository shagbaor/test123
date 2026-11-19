import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/catalog/repo/catalog_repo.dart';
import 'package:vorapicks/features/dashboard/models/home_state.dart';
import 'package:vorapicks/features/restaurants/repo/restaurants_repo.dart';

final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  ref.watch(appAuthStateProvider.select((value) => value.status));
  return HomeNotifier(
    locator<CatalogRepository>(),
    locator<RestaurantsRepository>(),
    ref,
  );
});

class HomeNotifier extends AuthBoundNotifier<HomeState> {
  HomeNotifier(this._catalogRepo, this._restaurantsRepo, Ref ref)
    : super(ref, const HomeState()) {
    initialize();
  }

  final CatalogRepository _catalogRepo;
  final RestaurantsRepository _restaurantsRepo;

  @override
  Future<void> onAuthenticated() async {
    await loadHomeData();
  }

  Future<void> loadHomeData() async {
    state = state.copyWith(isLoading: true, error: null);
    final categoriesResult = await _catalogRepo.getCategories();
    final productsResult = await _catalogRepo.getProducts();
    final restaurantsResult = await _restaurantsRepo.getNearbyRestaurants();

    state = state.copyWith(
      isLoading: false,
      categories: categoriesResult.data ?? const [],
      products: productsResult.data ?? const [],
      restaurants: restaurantsResult.data ?? const [],
      error:
          categoriesResult.error?.message ??
          productsResult.error?.message ??
          restaurantsResult.error?.message,
    );
  }

  void selectCategory(String categoryId) {
    state = state.copyWith(selectedCategoryId: categoryId);
  }

  Future<void> filterByCategory(String categoryId) async {
    state = state.copyWith(selectedCategoryId: categoryId, isLoading: true);
    final result = await _catalogRepo.getProducts(categoryId: categoryId);
    state = state.copyWith(
      isLoading: false,
      products: result.data ?? const [],
    );
  }

  Future<void> toggleFavorite(String productId) async {
    final updatedProducts = state.products.map((p) {
      if (p.id == productId) {
        return p.copyWith(isFavorite: !p.isFavorite);
      }
      return p;
    }).toList();
    state = state.copyWith(products: updatedProducts);

    final result = await _catalogRepo.toggleFavorite(productId: productId);
    if (result.error != null) {
      final revertedProducts = state.products.map((p) {
        if (p.id == productId) {
          return p.copyWith(isFavorite: !p.isFavorite);
        }
        return p;
      }).toList();
      state = state.copyWith(products: revertedProducts);
    }
  }

  Future<void> refresh() async => loadHomeData();
}
