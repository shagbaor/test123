import 'package:flutter/foundation.dart';
import 'package:vorapicks/features/catalog/models/product.dart';
import 'package:vorapicks/features/dashboard/models/filter_state.dart';

@immutable
class SearchState {
  const SearchState({
    this.query = '',
    this.recentSearches = const [],
    this.filterState = FilterState.defaults,
    this.results = const [],
    this.isLoading = false,
    this.hasSearched = false,
  });

  final String query;
  final List<String> recentSearches;
  final FilterState filterState;
  final List<Product> results;
  final bool isLoading;
  final bool hasSearched;

  SearchState copyWith({
    String? query,
    List<String>? recentSearches,
    FilterState? filterState,
    List<Product>? results,
    bool? isLoading,
    bool? hasSearched,
  }) {
    return SearchState(
      query: query ?? this.query,
      recentSearches: recentSearches ?? this.recentSearches,
      filterState: filterState ?? this.filterState,
      results: results ?? this.results,
      isLoading: isLoading ?? this.isLoading,
      hasSearched: hasSearched ?? this.hasSearched,
    );
  }
}
