import 'package:flutter/foundation.dart';

@immutable
class Category {
  const Category({
    required this.id,
    required this.name,
    required this.iconName,
    this.isSelected = false,
  });

  final String id;
  final String name;
  final String iconName; // maps to an IconData in the UI
  final bool isSelected;
}
