import 'package:flutter/foundation.dart';
import 'package:vorapicks/core/models/money.dart';

@immutable
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.unitLabel,
    required this.rating,
    required this.reviewCount,
    required this.stockCount,
    required this.soldCount,
    required this.deliveryEstimate,
    required this.description,
    required this.highlights,
    required this.images,
    required this.vendorName,
    this.isFavorite = false,
  });

  final String id;
  final String name;
  final String category;
  final Money price;
  final String unitLabel;
  final double rating;
  final int reviewCount;
  final int stockCount;
  final int soldCount;
  final String deliveryEstimate;
  final String description;
  final List<String> highlights;
  final List<String> images;
  final String vendorName;
  final bool isFavorite;

  Product copyWith({bool? isFavorite, List<String>? images}) => Product(
    id: id,
    name: name,
    category: category,
    price: price,
    unitLabel: unitLabel,
    rating: rating,
    reviewCount: reviewCount,
    stockCount: stockCount,
    soldCount: soldCount,
    deliveryEstimate: deliveryEstimate,
    description: description,
    highlights: highlights,
    images: images ?? this.images,
    vendorName: vendorName,
    isFavorite: isFavorite ?? this.isFavorite,
  );
}
