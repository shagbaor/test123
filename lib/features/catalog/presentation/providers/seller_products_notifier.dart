import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/features/catalog/models/seller_product.dart';
import 'package:vorapicks/features/catalog/models/seller_products_state.dart';
import 'package:vorapicks/gen/assets.gen.dart';

final StateNotifierProvider<
  SellerProductsNotifier,
  SellerProductsState
> sellerProductsProvider = StateNotifierProvider<
  SellerProductsNotifier,
  SellerProductsState
>((ref) {
  return SellerProductsNotifier();
});

class SellerProductsNotifier extends StateNotifier<SellerProductsState> {
  SellerProductsNotifier() : super(const SellerProductsState()) {
    _initMockProducts();
  }

  void _initMockProducts() {
    final mockItems = [
      SellerProduct(
        id: '1',
        title: 'Fresh Tomatoes',
        category: 'Vegetables',
        price: 1500,
        unit: 'per kg',
        stockQuantity: 45,
        status: 'Live',
        imageAsset: Assets.images.tomato1.path,
        description: 'Locally grown fresh red tomatoes.',
        soldCount: 120,
      ),
      SellerProduct(
        id: '2',
        title: 'Spinach Bundle',
        category: 'Vegetables',
        price: 800,
        unit: 'per bundle',
        stockQuantity: 30,
        status: 'Live',
        imageAsset: Assets.images.fromFarm.path,
        description: 'Fresh organic leafy spinach bundle.',
        soldCount: 85,
      ),
      SellerProduct(
        id: '3',
        title: 'Sweet Potatoes',
        category: 'Vegetables',
        price: 1200,
        unit: 'per kg',
        stockQuantity: 50,
        status: 'Live',
        imageAsset: Assets.images.tomato2.path,
        description: 'Sweet yellow potatoes harvested fresh.',
        soldCount: 98,
      ),
      SellerProduct(
        id: '4',
        title: 'Sweet Potatoes',
        category: 'Vegetables',
        price: 1200,
        unit: 'per kg',
        stockQuantity: 20,
        status: 'Popular',
        imageAsset: Assets.images.tomato3.path,
        description: 'Popular sweet potatoes grade A.',
        soldCount: 140,
      ),
      SellerProduct(
        id: '5',
        title: 'Organic Carrots',
        category: 'Vegetables',
        price: 950,
        unit: 'per kg',
        stockQuantity: 60,
        status: 'Live',
        imageAsset: Assets.images.fromFarm.path,
        description: 'Crispy sweet organic carrots.',
        soldCount: 75,
      ),
      SellerProduct(
        id: '6',
        title: 'Fresh Bell Peppers',
        category: 'Vegetables',
        price: 1800,
        unit: 'per kg',
        stockQuantity: 25,
        status: 'Live',
        imageAsset: Assets.images.tomato1.path,
        description: 'Vibrant red and green bell peppers.',
        soldCount: 62,
      ),
      SellerProduct(
        id: '7',
        title: 'Green Apples (Crate)',
        category: 'Fruits',
        price: 4500,
        unit: 'per crate',
        stockQuantity: 10,
        status: 'Draft',
        imageAsset: Assets.images.vendorPlaceholder.path,
        description: 'Fresh green crisp apples.',
        soldCount: 0,
      ),
      SellerProduct(
        id: '8',
        title: 'Fresh Strawberries',
        category: 'Fruits',
        price: 3200,
        unit: 'per pack',
        stockQuantity: 15,
        status: 'Draft',
        imageAsset: Assets.images.fromFarm.path,
        description: 'Sweet juicy strawberries pack.',
        soldCount: 0,
      ),
    ];

    state = state.copyWith(products: mockItems);
  }

  void setFilter(String filter) {
    state = state.copyWith(filter: filter);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void addProduct({
    required String title,
    required String category,
    required double price,
    required String unit,
    required int stockQuantity,
    required String description,
    String? imageAsset,
    String status = 'Live',
  }) {
    final newProduct = SellerProduct(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      category: category,
      price: price,
      unit: unit,
      stockQuantity: stockQuantity,
      status: status,
      imageAsset: imageAsset ?? Assets.images.tomato1.path,
      description: description,
    );

    state = state.copyWith(
      products: [newProduct, ...state.products],
      filter: 'all',
      searchQuery: '',
    );
  }

  void editProduct(SellerProduct product) {
    state = state.copyWith(
      products: state.products.map((p) => p.id == product.id ? product : p).toList(),
    );
  }

  void deleteProduct(String id) {
    state = state.copyWith(
      products: state.products.where((p) => p.id != id).toList(),
    );
  }
}
