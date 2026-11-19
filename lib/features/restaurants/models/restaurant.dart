import 'package:flutter/foundation.dart';
import 'package:vorapicks/core/models/money.dart';

@immutable
class RestaurantMenuItem {
  const RestaurantMenuItem({
    required this.id,
    required this.restaurantId,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.prepTimeMinutes,
    required this.categoryId,
    this.isPopular = false,
    this.isAvailable = true,
  });

  final String id;
  final String restaurantId;
  final String name;
  final String description;
  final String imageUrl;
  final Money price;
  final int prepTimeMinutes;
  final String categoryId;
  final bool isPopular;
  final bool isAvailable;
}

@immutable
class MenuCategory {
  const MenuCategory({required this.id, required this.name});

  final String id;
  final String name;
}

@immutable
class Restaurant {
  const Restaurant({
    required this.id,
    required this.name,
    required this.tagline,
    required this.heroImageUrl,
    required this.rating,
    required this.reviewCount,
    required this.isOpen,
    required this.deliveryTimeRange,
    required this.cuisineTags,
    required this.categories,
    required this.menuItems,
    this.deliveryFee = const Money(amount: 1500, currency: 'NGN'),
    this.prepTimeRange = '22 - 32 min',
    this.openingHours = 'Open till 08:50 pm',
    this.isVerified = true,
    this.logoImageUrl,
  });

  final String id;
  final String name;
  final String tagline;
  final String heroImageUrl;
  final double rating;
  final int reviewCount;
  final bool isOpen;
  final String deliveryTimeRange; // "25-35 min"
  final List<String> cuisineTags;
  final List<MenuCategory> categories;
  final List<RestaurantMenuItem> menuItems;
  final Money deliveryFee;
  final String prepTimeRange;
  final String openingHours;
  final bool isVerified;
  final String? logoImageUrl;
}
