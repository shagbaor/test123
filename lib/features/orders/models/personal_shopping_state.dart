import 'package:flutter/foundation.dart';

@immutable
class PersonalShoppingState {
  const PersonalShoppingState({
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
  });

  final bool isLoading;
  final String? error;
  final bool isSuccess;

  PersonalShoppingState copyWith({
    bool? isLoading,
    Object? error = _errorSentinel,
    bool? isSuccess,
  }) {
    return PersonalShoppingState(
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

const _errorSentinel = Object();
