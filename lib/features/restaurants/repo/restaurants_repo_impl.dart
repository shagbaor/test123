import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/models/money.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/restaurants/models/restaurant.dart';
import 'package:vorapicks/features/restaurants/repo/restaurants_repo.dart';
import 'package:vorapicks/gen/assets.gen.dart';

@LazySingleton(as: RestaurantsRepository)
class RestaurantsRepositoryImpl
    with BaseRepository
    implements RestaurantsRepository {
  @override
  Future<ApiResponse<Restaurant>> getRestaurant({
    required String restaurantId,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 500));

      // ponytail: mock returns Mama Titi's Kitchen for any id — swap with real API later
      const categories = <MenuCategory>[
        MenuCategory(id: 'all', name: 'All'),
        MenuCategory(id: 'rice', name: 'Rice Dishes'),
        MenuCategory(id: 'soups', name: 'Soups & Swallows'),
        MenuCategory(id: 'sides', name: 'Sides & Extras'),
      ];

      final menuItems = <RestaurantMenuItem>[
        RestaurantMenuItem(
          id: 'mi-1',
          restaurantId: restaurantId,
          name: 'Jollof Rice + Chicken',
          description:
              'Smoky party jollof rice served with a full chicken leg and coleslaw',
          imageUrl: Assets.images.foodNearYou.path,
          price: const Money(amount: 4500, currency: 'NGN'),
          prepTimeMinutes: 15,
          categoryId: 'rice',
          isPopular: true,
        ),
        RestaurantMenuItem(
          id: 'mi-2',
          restaurantId: restaurantId,
          name: 'Egusi Soup + Eba',
          description:
              'Rich melon seed soup with assorted meat, served with eba',
          imageUrl: Assets.images.fromRestaurants.path,
          price: const Money(amount: 5500, currency: 'NGN'),
          prepTimeMinutes: 20,
          categoryId: 'soups',
          isPopular: true,
        ),
        RestaurantMenuItem(
          id: 'mi-3',
          restaurantId: restaurantId,
          name: 'Fried Rice + Plantain',
          description:
              'Nigerian-style fried rice with sweet fried plantain and grilled chicken',
          imageUrl: Assets.images.onboard1.path,
          price: const Money(amount: 4200, currency: 'NGN'),
          prepTimeMinutes: 15,
          categoryId: 'rice',
        ),
        RestaurantMenuItem(
          id: 'mi-4',
          restaurantId: restaurantId,
          name: 'Pepper Soup (Goat)',
          description: 'Spicy aromatic goat meat pepper soup with fresh herbs',
          imageUrl: Assets.images.onboard2.path,
          price: const Money(amount: 6500, currency: 'NGN'),
          prepTimeMinutes: 25,
          categoryId: 'soups',
        ),
        RestaurantMenuItem(
          id: 'mi-5',
          restaurantId: restaurantId,
          name: 'Moi Moi',
          description:
              'Steamed bean pudding with egg and fish, wrapped in leaves',
          imageUrl: Assets.images.onboard3.path,
          price: const Money(amount: 1500, currency: 'NGN'),
          prepTimeMinutes: 10,
          categoryId: 'sides',
        ),
        RestaurantMenuItem(
          id: 'mi-6',
          restaurantId: restaurantId,
          name: 'Zobo Drink (500ml)',
          description: 'Chilled hibiscus drink with ginger and pineapple',
          imageUrl: Assets.images.tomato1.path,
          price: const Money(amount: 800, currency: 'NGN'),
          prepTimeMinutes: 5,
          categoryId: 'sides',
        ),
        RestaurantMenuItem(
          id: 'mi-7',
          restaurantId: restaurantId,
          name: 'Ofe Onugbu + Fufu',
          description:
              'Bitter leaf soup with assorted meat and stockfish, served with fufu',
          imageUrl: Assets.images.tomato2.path,
          price: const Money(amount: 7.50, currency: 'NGN'),
          prepTimeMinutes: 25,
          categoryId: 'soups',
          isAvailable: false,
        ),
      ];

      return Restaurant(
        id: restaurantId,
        name: "Mama Titi's Kitchen",
        tagline: 'Authentic Nigerian home cooking',
        heroImageUrl: Assets.images.foodNearYou.path,
        logoImageUrl: Assets.images.fromRestaurants.path,
        rating: 4.9,
        reviewCount: 312,
        isOpen: true,
        isVerified: true,
        openingHours: 'Open till 08:50 pm',
        prepTimeRange: '22 - 32 min',
        deliveryFee: const Money(amount: 1500, currency: 'NGN'),
        deliveryTimeRange: '25-35 min',
        cuisineTags: const ['Jollof Rice', 'Egusi Soup', 'Suya'],
        categories: categories,
        menuItems: menuItems,
      );
    });
  }

  @override
  Future<ApiResponse<List<Restaurant>>> getNearbyRestaurants() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 500));

      // ponytail: mock returns 2 restaurants — swap with real API later
      return const <Restaurant>[
        Restaurant(
          id: 'rest-1',
          name: "Mama Titi's Kitchen",
          tagline: 'Authentic Nigerian home cooking',
          heroImageUrl: 'assets/images/food_near_you.png',
          rating: 4.9,
          reviewCount: 312,
          isOpen: true,
          deliveryTimeRange: '25-35 min',
          cuisineTags: ['Jollof Rice', 'Egusi Soup', 'Suya'],
          categories: [],
          menuItems: [],
        ),
        Restaurant(
          id: 'rest-2',
          name: 'Flame & Grill House',
          tagline: 'Charcoal-grilled meats & sides',
          heroImageUrl: 'assets/images/from_restaurants.png',
          rating: 4.7,
          reviewCount: 198,
          isOpen: true,
          deliveryTimeRange: '20-30 min',
          cuisineTags: ['Suya', 'Grilled Chicken', 'BBQ Ribs'],
          categories: [],
          menuItems: [],
        ),
      ];
    });
  }
}
