import 'package:flutter/foundation.dart';

@immutable
class ShoppingRequest {
  const ShoppingRequest({
    required this.itemsDescription,
    required this.deliveryTimeFrame,
    required this.budget,
    this.additionalNotes,
  });

  final String itemsDescription;
  final String deliveryTimeFrame;
  final double budget;
  final String? additionalNotes;

  ShoppingRequest copyWith({
    String? itemsDescription,
    String? deliveryTimeFrame,
    double? budget,
    String? additionalNotes,
  }) {
    return ShoppingRequest(
      itemsDescription: itemsDescription ?? this.itemsDescription,
      deliveryTimeFrame: deliveryTimeFrame ?? this.deliveryTimeFrame,
      budget: budget ?? this.budget,
      additionalNotes: additionalNotes ?? this.additionalNotes,
    );
  }
}
