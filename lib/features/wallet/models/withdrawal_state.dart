import 'package:flutter/foundation.dart';

@immutable
class WithdrawalState {
  const WithdrawalState({
    this.walletSelected = false,
    this.amount = 0,
    this.hasPin = true,
    this.pin = '123456',
    this.enteredPin = '',
    this.createdPin = '',
    this.confirmPin = '',
    this.pinError,
  });

  final bool walletSelected;
  final double amount;
  final bool hasPin;
  final String pin;
  final String enteredPin;
  final String createdPin;
  final String confirmPin;
  final String? pinError;

  double get serviceFee => amount > 0 ? 100 : 0;
  double get amountToReceive => (amount - serviceFee).clamp(0, double.infinity);

  WithdrawalState copyWith({
    bool? walletSelected,
    double? amount,
    bool? hasPin,
    String? pin,
    String? enteredPin,
    String? createdPin,
    String? confirmPin,
    Object? pinError = _undefined,
  }) {
    return WithdrawalState(
      walletSelected: walletSelected ?? this.walletSelected,
      amount: amount ?? this.amount,
      hasPin: hasPin ?? this.hasPin,
      pin: pin ?? this.pin,
      enteredPin: enteredPin ?? this.enteredPin,
      createdPin: createdPin ?? this.createdPin,
      confirmPin: confirmPin ?? this.confirmPin,
      pinError: pinError == _undefined ? this.pinError : pinError as String?,
    );
  }
}

const Object _undefined = Object();

