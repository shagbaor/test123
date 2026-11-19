import 'package:flutter/foundation.dart';

@immutable
class Coupon {
  const Coupon({
    required this.code,
    this.discountPercent,
  });

  final String code;
  final double? discountPercent;
}
