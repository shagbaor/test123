import 'package:vorapicks/features/restaurants/models/restaurant.dart';

class RestaurantsState {
  const RestaurantsState({
    this.restaurant,
    this.isLoading = false,
    this.selectedCategoryId = 'all',
    this.cartItemCount = 0,
    this.cartTotal,
    this.error,
  });

  final Restaurant? restaurant;
  final bool isLoading;
  final String selectedCategoryId;
  final int cartItemCount;
  final dynamic cartTotal;
  final String? error;

  List<RestaurantMenuItem> get filteredMenuItems {
    final items = restaurant?.menuItems ?? const <RestaurantMenuItem>[];
    if (selectedCategoryId == 'all') return items;
    return items.where((i) => i.categoryId == selectedCategoryId).toList();
  }

  RestaurantsState copyWith({
    Restaurant? restaurant,
    bool? isLoading,
    String? selectedCategoryId,
    int? cartItemCount,
    Object? cartTotal = _cartTotalSentinel,
    Object? error = _errorSentinel,
  }) {
    return RestaurantsState(
      restaurant: restaurant ?? this.restaurant,
      isLoading: isLoading ?? this.isLoading,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      cartItemCount: cartItemCount ?? this.cartItemCount,
      cartTotal: identical(cartTotal, _cartTotalSentinel)
          ? this.cartTotal
          : cartTotal,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
    );
  }
}

const _cartTotalSentinel = Object();
const _errorSentinel = Object();
