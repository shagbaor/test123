class PersonalRequestDetailState {
  const PersonalRequestDetailState({
    this.items = const [],
    this.isLoading = false,
    this.error,
  });

  final List<String> items;
  final bool isLoading;
  final String? error;

  PersonalRequestDetailState copyWith({
    List<String>? items,
    bool? isLoading,
    Object? error = _errorSentinel,
  }) {
    return PersonalRequestDetailState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
    );
  }
}

const _errorSentinel = Object();
