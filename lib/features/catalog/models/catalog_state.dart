import 'package:vorapicks/features/catalog/models/product.dart';

class CatalogState {
  const CatalogState({
    this.product,
    this.isLoading = false,
    this.isAddingToCart = false,
    this.selectedImageIndex = 0,
    this.quantity = 1,
    this.selectedTab = ProductTab.description,
    this.error,
    this.addToCartSuccess = false,
  });

  final Product? product;
  final bool isLoading;
  final bool isAddingToCart;
  final int selectedImageIndex;
  final int quantity;
  final ProductTab selectedTab;
  final String? error;
  final bool addToCartSuccess;

  List<String> get images => product?.images.isNotEmpty == true
      ? product!.images
      : const [
          'assets/images/tomato_1.png',
          'assets/images/tomato_2.png',
          'assets/images/tomato_3.png',
        ];

  CatalogState copyWith({
    Product? product,
    bool? isLoading,
    bool? isAddingToCart,
    int? selectedImageIndex,
    int? quantity,
    ProductTab? selectedTab,
    Object? error = _errorSentinel,
    bool? addToCartSuccess,
  }) => CatalogState(
    product: product ?? this.product,
    isLoading: isLoading ?? this.isLoading,
    isAddingToCart: isAddingToCart ?? this.isAddingToCart,
    selectedImageIndex: selectedImageIndex ?? this.selectedImageIndex,
    quantity: quantity ?? this.quantity,
    selectedTab: selectedTab ?? this.selectedTab,
    error: identical(error, _errorSentinel) ? this.error : error as String?,
    addToCartSuccess: addToCartSuccess ?? this.addToCartSuccess,
  );


  bool get isDescriptionTab => selectedTab == .description;
}

enum ProductTab { description, reviews }

const _errorSentinel = Object();
