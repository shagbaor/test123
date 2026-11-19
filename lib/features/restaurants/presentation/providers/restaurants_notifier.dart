import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/core/models/money.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/home_notifier.dart';
import 'package:vorapicks/features/restaurants/models/restaurant.dart';
import 'package:vorapicks/features/restaurants/models/restaurants_state.dart';
import 'package:vorapicks/features/restaurants/repo/restaurants_repo.dart';

final StateNotifierProviderFamily<RestaurantsNotifier, RestaurantsState, String>
    restaurantsProvider = StateNotifierProvider.family<
        RestaurantsNotifier, RestaurantsState, String>((ref, restaurantId) {
  ref.watch(appAuthStateProvider.select((value) => value.status));

  // Pre-populate with basic data if available from the home screen
  final homeState = ref.read(homeProvider);
  final initialRestaurant = homeState.restaurants
      .where((r) => r.id == restaurantId)
      .firstOrNull;

  return RestaurantsNotifier(
    locator<RestaurantsRepository>(),
    ref,
    restaurantId,
    initialRestaurant: initialRestaurant,
  );
});

class RestaurantsNotifier extends AuthBoundNotifier<RestaurantsState> {
  RestaurantsNotifier(
    this._repo,
    Ref ref,
    this.restaurantId, {
    Restaurant? initialRestaurant,
  }) : super(ref, RestaurantsState(restaurant: initialRestaurant)) {
    initialize();
  }

  final RestaurantsRepository _repo;
  final String restaurantId;

  @override
  Future<void> onAuthenticated() async {
    // Automatically load when authenticated/created
    await loadRestaurant();
  }

  Future<void> loadRestaurant() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getRestaurant(restaurantId: restaurantId);
    state = state.copyWith(
      isLoading: false,
      restaurant: result.data,
      error: result.error?.message,
    );
  }

  void selectCategory(String categoryId) {
    state = state.copyWith(selectedCategoryId: categoryId);
  }

  void addToCart(RestaurantMenuItem menuItem) {
    final currentTotal = state.cartTotal is Money
        ? (state.cartTotal as Money).amount
        : 0.0;
    state = state.copyWith(
      cartItemCount: state.cartItemCount + 1,
      cartTotal: Money(
        amount: currentTotal + menuItem.price.amount,
        currency: menuItem.price.currency,
      ),
    );
  }

  Future<void> refresh() async {
    await loadRestaurant();
  }
}
