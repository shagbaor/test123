import 'package:vorapicks/features/catalog/models/seller_product.dart';

class SellerProductsState {
  const SellerProductsState({
    this.products = const [],
    this.filter = 'all',
    this.searchQuery = '',
    this.isLoading = false,
    this.error,
  });

  final List<SellerProduct> products;
  final String filter;
  final String searchQuery;
  final bool isLoading;
  final String? error;

  int get totalCount => products.length;
  int get publishedCount => products.where((p) => p.isLive).length;
  int get draftCount => products.where((p) => p.isDraft).length;

  List<SellerProduct> get filteredProducts {
    return products.where((product) {
      if (filter == 'published' && !product.isLive) return false;
      if (filter == 'draft' && !product.isDraft) return false;
      if (searchQuery.isNotEmpty) {
        final query = searchQuery.toLowerCase();
        return product.title.toLowerCase().contains(query) ||
            product.category.toLowerCase().contains(query);
      }
      return true;
    }).toList();
  }

  SellerProductsState copyWith({
    List<SellerProduct>? products,
    String? filter,
    String? searchQuery,
    bool? isLoading,
    Object? error = _sentinel,
  }) {
    return SellerProductsState(
      products: products ?? this.products,
      filter: filter ?? this.filter,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error as String?,
    );
  }
}

const _sentinel = Object();
