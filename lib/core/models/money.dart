import 'package:flutter/foundation.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';

@immutable
class Money {
  const Money({required this.amount, this.currency = 'NGN'});

  final double amount;
  final String currency;

  Money operator +(Money other) => Money(
    amount: amount + other.amount,
    currency: currency,
  );

  Money operator *(int multiplier) => Money(
    amount: amount * multiplier,
    currency: currency,
  );

  Money operator -(Money other) => Money(
    amount: amount - other.amount,
    currency: currency,
  );

  String get formatted => amount.naira;

  @override
  bool operator ==(Object other) =>
      other is Money && other.amount == amount && other.currency == currency;

  @override
  int get hashCode => Object.hash(amount, currency);

  @override
  String toString() => formatted;
}
