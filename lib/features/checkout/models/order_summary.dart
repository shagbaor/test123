import 'package:flutter/foundation.dart';
import 'package:vorapicks/core/models/money.dart';

@immutable
class OrderSummaryItem {
  const OrderSummaryItem({
    required this.productName,
    required this.productImage,
    required this.price,
  });

  final String productName;
  final String productImage;
  final Money price;
}

@immutable
class OrderSummary {
  const OrderSummary({
    required this.items,
    required this.deliveryAddress,
    required this.paymentMethodLabel,
    required this.isPaymentProtectionActive,
    required this.subtotal,
    required this.deliveryFee,
    required this.serviceFee,
    required this.total,
  });

  final List<OrderSummaryItem> items;
  final String deliveryAddress;
  final String paymentMethodLabel;
  final bool isPaymentProtectionActive;
  final Money subtotal;
  final Money deliveryFee;
  final Money serviceFee;
  final Money total;
}
