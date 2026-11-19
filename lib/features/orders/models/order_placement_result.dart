import 'package:flutter/foundation.dart';

@immutable
class OrderPlacementResult {
  const OrderPlacementResult({
    required this.orderId,
    required this.status,
    this.escrowMessage =
        'Your payment is held securely and will only be released '
        'to the seller once you confirm delivery.',
    this.redirectTarget = 'tracking',
  });

  final String orderId;
  final String status;
  final String escrowMessage;
  final String redirectTarget;
}
