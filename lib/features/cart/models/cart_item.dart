import 'package:flutter/foundation.dart';
import 'package:vorapicks/core/models/money.dart';

@immutable
class CartItem {
  const CartItem({
    required this.id,
    required this.productId,
    required this.vendorName,
    required this.productName,
    required this.productImage,
    required this.unitPrice,
    required this.quantity,
  });

  final String id;
  final String productId;
  final String vendorName;
  final String productName;
  final String productImage;
  final Money unitPrice;
  final int quantity;

  Money get lineTotal =>
      Money(amount: unitPrice.amount * quantity, currency: unitPrice.currency);

  CartItem copyWith({int? quantity}) => CartItem(
    id: id,
    productId: productId,
    vendorName: vendorName,
    productName: productName,
    productImage: productImage,
    unitPrice: unitPrice,
    quantity: quantity ?? this.quantity,
  );
}
