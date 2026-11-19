class SecurityPinState {
  const SecurityPinState({
    this.lastUpdated = 'May 20, 2025',
    this.isLoading = false,
    this.error,
  });

  final String lastUpdated;
  final bool isLoading;
  final String? error;

  SecurityPinState copyWith({
    String? lastUpdated,
    bool? isLoading,
    Object? error = _errorSentinel,
  }) {
    return SecurityPinState(
      lastUpdated: lastUpdated ?? this.lastUpdated,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
    );
  }
}

const _errorSentinel = Object();

