import 'package:flutter/foundation.dart';

enum PaymentStatus { processing, success, failed }

@immutable
class PaymentPollResult {
  const PaymentPollResult({required this.status});
  final PaymentStatus status;
}
