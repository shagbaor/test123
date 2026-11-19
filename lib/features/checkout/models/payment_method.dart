import 'package:flutter/foundation.dart';
import 'package:vorapicks/core/models/money.dart';

enum PaymentMethodType { bankTransfer, wallet }

@immutable
class PaymentMethod {
  const PaymentMethod({
    required this.id,
    required this.type,
    required this.label,
    this.subtitle,
    this.iconAsset,
    this.isAvailable = true,
  });

  final String id;
  final PaymentMethodType type;
  final String label;
  final String? subtitle;
  final String? iconAsset;
  final bool isAvailable;
}

@immutable
class WalletBalance {
  const WalletBalance({required this.amount});
  final Money amount;
}
