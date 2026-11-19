import 'package:vorapicks/features/catalog/models/category.dart';
import 'package:vorapicks/features/catalog/models/product.dart';
import 'package:vorapicks/features/restaurants/models/restaurant.dart';

class HomeState {
  const HomeState({
    this.categories = const [],
    this.products = const [],
    this.restaurants = const [],
    this.selectedCategoryId = 'all',
    this.isLoading = false,
    this.error,
  });

  final List<Category> categories;
  final List<Product> products;
  final List<Restaurant> restaurants;
  final String selectedCategoryId;
  final bool isLoading;
  final String? error;

  HomeState copyWith({
    List<Category>? categories,
    List<Product>? products,
    List<Restaurant>? restaurants,
    String? selectedCategoryId,
    bool? isLoading,
    Object? error = _errorSentinel,
  }) {
    return HomeState(
      categories: categories ?? this.categories,
      products: products ?? this.products,
      restaurants: restaurants ?? this.restaurants,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
    );
  }
}

const _errorSentinel = Object();
