import 'package:vorapicks/features/catalog/models/product.dart';

class WishlistState {
  const WishlistState({
    this.products = const [],
    this.isLoading = false,
    this.error,
  });

  final List<Product> products;
  final bool isLoading;
  final String? error;

  WishlistState copyWith({
    List<Product>? products,
    bool? isLoading,
    Object? error = _errorSentinel,
  }) {
    return WishlistState(
      products: products ?? this.products,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
    );
  }
}

const _errorSentinel = Object();
