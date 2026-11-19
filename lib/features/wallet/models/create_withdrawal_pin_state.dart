class CreateWithdrawalPinState {
  const CreateWithdrawalPinState({
    this.isConfirmStep = false,
    this.pin = '',
    this.confirmPin = '',
    this.error,
  });

  final bool isConfirmStep;
  final String pin;
  final String confirmPin;
  final String? error;

  String get currentPin => isConfirmStep ? confirmPin : pin;

  CreateWithdrawalPinState copyWith({
    bool? isConfirmStep,
    String? pin,
    String? confirmPin,
    Object? error = _errorSentinel,
  }) {
    return CreateWithdrawalPinState(
      isConfirmStep: isConfirmStep ?? this.isConfirmStep,
      pin: pin ?? this.pin,
      confirmPin: confirmPin ?? this.confirmPin,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
    );
  }
}

const _errorSentinel = Object();

