import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/features/catalog/repo/catalog_repo.dart';
import 'package:vorapicks/features/dashboard/models/filter_state.dart';
import 'package:vorapicks/features/dashboard/models/search_state.dart';

final searchProvider = StateNotifierProvider<SearchNotifier, SearchState>((
  ref,
) {
  return SearchNotifier(locator<CatalogRepository>());
});

class SearchNotifier extends StateNotifier<SearchState> {
  SearchNotifier(this._catalogRepo) : super(const SearchState());

  final CatalogRepository _catalogRepo;
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void updateQuery(String query) {
    state = state.copyWith(query: query);
    _debounce?.cancel();
    if (query.trim().isEmpty) {
      state = state.copyWith(results: [], hasSearched: false);
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 400), () {
      search(query);
    });
  }

  Future<void> search(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      state = state.copyWith(results: [], hasSearched: false);
      return;
    }

    state = state.copyWith(isLoading: true, hasSearched: true);

    final result = await _catalogRepo.getProducts();
    final allProducts = result.data ?? [];

    final filtered = allProducts.where((product) {
      final matchesQuery =
          product.name.toLowerCase().contains(trimmed.toLowerCase()) ||
          product.category.toLowerCase().contains(trimmed.toLowerCase()) ||
          product.vendorName.toLowerCase().contains(trimmed.toLowerCase());

      final filter = state.filterState;
      final matchesCategory =
          filter.categories.isEmpty ||
          filter.categories.contains(product.category.toLowerCase());
      final matchesPrice =
          product.price.amount >= filter.priceRange.start &&
          product.price.amount <= filter.priceRange.end;
      final matchesStock = !filter.inStockOnly || product.stockCount > 0;

      return matchesQuery && matchesCategory && matchesPrice && matchesStock;
    }).toList();

    state = state.copyWith(isLoading: false, results: filtered);

    _addToRecentSearches(trimmed);
  }

  void applyFilter(FilterState filter) {
    state = state.copyWith(filterState: filter);
    if (state.hasSearched) {
      search(state.query);
    }
  }

  void removeCategory(String category) {
    final updated = state.filterState.toggleCategory(category);
    state = state.copyWith(filterState: updated);
    if (state.hasSearched) search(state.query);
  }

  void removePriceFilter() {
    state = state.copyWith(
      filterState: state.filterState.copyWith(
        priceRange: FilterState.defaults.priceRange,
      ),
    );
    if (state.hasSearched) search(state.query);
  }

  void removeFarmType(String type) {
    final updated = state.filterState.toggleFarmType(type);
    state = state.copyWith(filterState: updated);
    if (state.hasSearched) search(state.query);
  }

  void removeInStockFilter() {
    state = state.copyWith(
      filterState: state.filterState.copyWith(inStockOnly: false),
    );
    if (state.hasSearched) search(state.query);
  }

  void _addToRecentSearches(String query) {
    final updated = [
      query,
      ...state.recentSearches.where((s) => s != query),
    ].take(10).toList();
    state = state.copyWith(recentSearches: updated);
  }

  void clearRecentSearches() {
    state = state.copyWith(recentSearches: []);
  }

  void clearAll() {
    state = const SearchState();
  }
}
