import 'package:flutter/foundation.dart';

@immutable
class PlaceOrderResult {
  const PlaceOrderResult({
    required this.orderId,
    required this.paymentReference,
  });

  final String orderId;
  final String paymentReference;
}
