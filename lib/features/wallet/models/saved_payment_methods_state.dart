import 'package:flutter/foundation.dart';
import 'package:vorapicks/features/wallet/models/saved_payment_method.dart';

@immutable
class SavedPaymentMethodsState {
  const SavedPaymentMethodsState({
    this.methods = const [],
    this.isLoading = false,
    this.error,
  });

  final List<SavedPaymentMethod> methods;
  final bool isLoading;
  final String? error;

  SavedPaymentMethodsState copyWith({
    List<SavedPaymentMethod>? methods,
    bool? isLoading,
    Object? error = _sentinel,
  }) {
    return SavedPaymentMethodsState(
      methods: methods ?? this.methods,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error as String?,
    );
  }
}

const _sentinel = Object();
