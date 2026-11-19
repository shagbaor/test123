class EnterWithdrawalPinState {
  const EnterWithdrawalPinState({
    this.enteredPin = '',
    this.error,
  });

  final String enteredPin;
  final String? error;

  EnterWithdrawalPinState copyWith({
    String? enteredPin,
    Object? error = _errorSentinel,
  }) {
    return EnterWithdrawalPinState(
      enteredPin: enteredPin ?? this.enteredPin,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
    );
  }
}

const _errorSentinel = Object();

