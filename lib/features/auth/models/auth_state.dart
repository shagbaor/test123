class AuthState {
  const AuthState({
    this.isLoading = false,
    this.isVerifying = false,
    this.error,
  });

  final bool isLoading;
  final bool isVerifying;
  final String? error;

  AuthState copyWith({
    bool? isLoading,
    bool? isVerifying,
    Object? error = _errorSentinel,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isVerifying: isVerifying ?? this.isVerifying,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
    );
  }
}

const _errorSentinel = Object();
