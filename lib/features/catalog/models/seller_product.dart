class SellerProduct {
  const SellerProduct({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    this.unit = 'per kg',
    this.stockQuantity = 50,
    this.status = 'Live',
    this.imageAsset,
    this.description = '',
    this.soldCount = 0,
  });

  final String id;
  final String title;
  final String category;
  final double price;
  final String unit;
  final int stockQuantity;
  final String status;
  final String? imageAsset;
  final String description;
  final int soldCount;

  bool get isLive => status.toLowerCase() == 'live' || status.toLowerCase() == 'popular';
  bool get isDraft => status.toLowerCase() == 'draft';

  SellerProduct copyWith({
    String? id,
    String? title,
    String? category,
    double? price,
    String? unit,
    int? stockQuantity,
    String? status,
    String? imageAsset,
    String? description,
    int? soldCount,
  }) {
    return SellerProduct(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      price: price ?? this.price,
      unit: unit ?? this.unit,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      status: status ?? this.status,
      imageAsset: imageAsset ?? this.imageAsset,
      description: description ?? this.description,
      soldCount: soldCount ?? this.soldCount,
    );
  }
}
