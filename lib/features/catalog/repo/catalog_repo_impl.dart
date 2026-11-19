import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/models/money.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/catalog/models/category.dart';
import 'package:vorapicks/features/catalog/models/product.dart';
import 'package:vorapicks/features/catalog/repo/catalog_repo.dart';

@LazySingleton(as: CatalogRepository)
class CatalogRepositoryImpl with BaseRepository implements CatalogRepository {
  final Set<String> _favoritedIds = {'p-1', 'p-2', 'p-4'};

  @override
  Future<ApiResponse<Product>> getProduct({required String productId}) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      final baseProduct = _mockProducts.firstWhere(
        (p) => p.id == productId,
        orElse: () => Product(
          id: productId,
          name: 'Fresh Tomatoes',
          category: 'Vegetables',
          price: const Money(amount: 1500),
          unitLabel: 'per kg',
          rating: 4.8,
          reviewCount: 124,
          stockCount: 50,
          soldCount: 340,
          deliveryEstimate: '1d',
          description:
              'Sun-ripened tomatoes grown without pesticides on our family farm. '
              'Rich in flavor and perfect for sauces, salads, and fresh eating. '
              'Picked fresh every morning.',
          highlights: const [
            'No pesticides or chemicals',
            'Freshly harvested daily',
            'Eco-friendly packaging',
            'Satisfaction guaranteed',
          ],
          images: const [
            'assets/images/from_farm.png',
            'assets/images/food_near_you.png',
            'assets/images/vendor_placeholder.png',
          ],
          vendorName: 'Green Valley Farm',
        ),
      );
      return baseProduct.copyWith(
        isFavorite: _favoritedIds.contains(productId),
      );
    });
  }

  @override
  Future<ApiResponse<void>> toggleFavorite({required String productId}) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 200));
      if (_favoritedIds.contains(productId)) {
        _favoritedIds.remove(productId);
      } else {
        _favoritedIds.add(productId);
      }
    });
  }

  @override
  Future<ApiResponse<void>> addToCart({
    required String productId,
    required int quantity,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 600));
    });
  }

  @override
  Future<ApiResponse<List<Product>>> getProducts({String? categoryId}) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      var products = _mockProducts;
      if (categoryId != null && categoryId != 'all') {
        products = products
            .where((p) => p.category.toLowerCase() == categoryId)
            .toList();
      }
      return products
          .map((p) => p.copyWith(isFavorite: _favoritedIds.contains(p.id)))
          .toList();
    });
  }

  @override
  Future<ApiResponse<List<Category>>> getCategories() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      return const <Category>[
        Category(id: 'all', name: 'All', iconName: 'grid'),
        Category(id: 'vegetables', name: 'Vegetables', iconName: 'leaf'),
        Category(id: 'fruits', name: 'Fruits', iconName: 'apple'),
        Category(id: 'grains', name: 'Grains', iconName: 'wheat'),
        Category(id: 'dairy', name: 'Dairy', iconName: 'cup'),
      ];
    });
  }

  // ponytail: mock product list — swap with real API when backend is ready
  static const _mockProducts = <Product>[
    Product(
      id: 'p-1',
      name: 'Fresh Tomatoes',
      category: 'Vegetables',
      price: Money(amount: 850),
      unitLabel: 'per kg',
      rating: 4.8,
      reviewCount: 124,
      stockCount: 50,
      soldCount: 340,
      deliveryEstimate: '1d',
      description: 'Sun-ripened tomatoes grown without pesticides.',
      highlights: [
        'No pesticides',
        'Freshly harvested',
        'Eco-friendly packaging',
      ],
      images: [
        'assets/images/from_farm.png',
        'assets/images/tomato_1.png',
        'assets/images/tomato_2.png',
        'assets/images/tomato_3.png',
      ],
      vendorName: 'GreenLeaf Farms',
    ),
    Product(
      id: 'p-2',
      name: 'Sweet Mangoes',
      category: 'Fruits',
      price: Money(amount: 850),
      unitLabel: 'per kg',
      rating: 4.7,
      reviewCount: 89,
      stockCount: 40,
      soldCount: 210,
      deliveryEstimate: '1d',
      description: 'Sweet, juicy mangoes fresh from the orchard.',
      highlights: ['Tree-ripened', 'Naturally sweet', 'No additives'],
      images: [
        'assets/images/from_farm.png',
        'assets/images/tomato_1.png',
        'assets/images/tomato_2.png',
        'assets/images/tomato_3.png',
      ],
      vendorName: 'GreenLeaf Farms',
    ),
    Product(
      id: 'p-3',
      name: 'Brown Rice',
      category: 'Grains',
      price: Money(amount: 850),
      unitLabel: 'per kg',
      rating: 4.6,
      reviewCount: 67,
      stockCount: 80,
      soldCount: 150,
      deliveryEstimate: '2d',
      description: 'Whole grain brown rice, rich in fiber and nutrients.',
      highlights: ['Whole grain', 'High fiber', 'No preservatives'],
      images: [
        'assets/images/from_farm.png',
        'assets/images/tomato_1.png',
        'assets/images/tomato_2.png',
        'assets/images/tomato_3.png',
      ],
      vendorName: 'GreenLeaf Farms',
    ),
    Product(
      id: 'p-4',
      name: 'Free Range Eggs',
      category: 'Dairy',
      price: Money(amount: 850),
      unitLabel: 'per dozen',
      rating: 4.9,
      reviewCount: 203,
      stockCount: 30,
      soldCount: 500,
      deliveryEstimate: '1d',
      description: 'Farm-fresh free-range eggs from happy hens.',
      highlights: ['Free range', 'Antibiotic-free', 'Farm fresh'],
      images: [
        'assets/images/from_farm.png',
        'assets/images/tomato_1.png',
        'assets/images/tomato_2.png',
        'assets/images/tomato_3.png',
      ],
      vendorName: 'Happy Hens Farm',
    ),
  ];
}
