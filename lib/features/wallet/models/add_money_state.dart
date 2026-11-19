import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

@immutable
class AddMoneyState {
  const AddMoneyState({
    this.selectedPaymentMethod,
    this.selectedAmount,
    this.customAmount,
    this.selectedBank,
    this.isLoading = false,
    this.error,
  });

  final PaymentMethod? selectedPaymentMethod;
  final double? selectedAmount;
  final double? customAmount;
  final BankOption? selectedBank;
  final bool isLoading;
  final String? error;

  double get effectiveAmount => customAmount ?? selectedAmount ?? 0;

  AddMoneyState copyWith({
    Object? selectedPaymentMethod = _sentinel,
    Object? selectedAmount = _sentinel,
    Object? customAmount = _sentinel,
    Object? selectedBank = _sentinel,
    bool? isLoading,
    Object? error = _sentinel,
  }) {
    return AddMoneyState(
      selectedPaymentMethod: identical(selectedPaymentMethod, _sentinel)
          ? this.selectedPaymentMethod
          : selectedPaymentMethod as PaymentMethod?,
      selectedAmount: identical(selectedAmount, _sentinel)
          ? this.selectedAmount
          : selectedAmount as double?,
      customAmount: identical(customAmount, _sentinel)
          ? this.customAmount
          : customAmount as double?,
      selectedBank: identical(selectedBank, _sentinel)
          ? this.selectedBank
          : selectedBank as BankOption?,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error as String?,
    );
  }
}

const _sentinel = Object();

enum PaymentMethod {
  bankTransfer,
  debitCard,
}

@immutable
class BankOption {
  const BankOption({
    required this.id,
    required this.name,
    required this.icon,
    required this.iconBackgroundColor,
  });

  final String id;
  final String name;
  final IconData icon;
  final Color iconBackgroundColor;
}

final bankOptions = [
  BankOption(
    id: 'gtbank',
    name: 'GTBank',
    icon: PhosphorIcons.bank(),
    iconBackgroundColor: const Color(0xFFF97316),
  ),
  BankOption(
    id: 'access',
    name: 'Access Bank',
    icon: PhosphorIcons.bank(),
    iconBackgroundColor: const Color(0xFFEF4444),
  ),
];

const presetAmounts = [500.0, 1000.0, 2000.0, 5000.0, 10000.0, 20000.0];
