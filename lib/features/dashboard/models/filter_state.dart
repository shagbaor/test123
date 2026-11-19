import 'package:flutter/material.dart';

@immutable
class FilterState {
  const FilterState({
    this.categories = const {},
    this.priceRange = const RangeValues(500, 50000),
    this.farmType = const {},
    this.inStockOnly = false,
  });

  final Set<String> categories;
  final RangeValues priceRange;
  final Set<String> farmType;
  final bool inStockOnly;

  bool get hasActiveFilters =>
      categories.isNotEmpty ||
      priceRange != const RangeValues(500, 50000) ||
      farmType.isNotEmpty ||
      inStockOnly;

  int get activeFilterCount {
    var count = 0;
    if (categories.isNotEmpty) count++;
    if (priceRange != const RangeValues(500, 50000)) count++;
    if (farmType.isNotEmpty) count++;
    if (inStockOnly) count++;
    return count;
  }

  FilterState copyWith({
    Set<String>? categories,
    RangeValues? priceRange,
    Set<String>? farmType,
    bool? inStockOnly,
  }) {
    return FilterState(
      categories: categories ?? this.categories,
      priceRange: priceRange ?? this.priceRange,
      farmType: farmType ?? this.farmType,
      inStockOnly: inStockOnly ?? this.inStockOnly,
    );
  }

  FilterState toggleCategory(String category) {
    final updated = Set<String>.from(categories);
    if (updated.contains(category)) {
      updated.remove(category);
    } else {
      updated.add(category);
    }
    return copyWith(categories: updated);
  }

  FilterState toggleFarmType(String type) {
    final updated = Set<String>.from(farmType);
    if (updated.contains(type)) {
      updated.remove(type);
    } else {
      updated.add(type);
    }
    return copyWith(farmType: updated);
  }

  static const defaults = FilterState();

  FilterState reset() => defaults;
}
