import 'package:flutter/foundation.dart';
import 'package:vorapicks/core/models/money.dart';
import 'package:vorapicks/features/cart/models/cart_item.dart';
import 'package:vorapicks/features/cart/models/coupon.dart';

@immutable
class Cart {
  const Cart({
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.serviceFee,
    required this.total,
    required this.itemCount,
    this.appliedCoupon,
  });

  final List<CartItem> items;
  final Money subtotal;
  final Money deliveryFee;
  final Money serviceFee;
  final Money total;
  final int itemCount;
  final Coupon? appliedCoupon;

  bool get isEmpty => items.isEmpty;

  Cart copyWith({
    List<CartItem>? items,
    Money? subtotal,
    Money? deliveryFee,
    Money? serviceFee,
    Money? total,
    int? itemCount,
    Coupon? appliedCoupon,
  }) => Cart(
    items: items ?? this.items,
    subtotal: subtotal ?? this.subtotal,
    deliveryFee: deliveryFee ?? this.deliveryFee,
    serviceFee: serviceFee ?? this.serviceFee,
    total: total ?? this.total,
    itemCount: itemCount ?? this.itemCount,
    appliedCoupon: appliedCoupon ?? this.appliedCoupon,
  );
}
