class NotesBoardState {
  const NotesBoardState({
    this.isLoading = false,
    this.items = const [],
    this.error,
  });

  final bool isLoading;
  final List<String> items;
  final String? error;

  NotesBoardState copyWith({
    bool? isLoading,
    List<String>? items,
    Object? error = _errorSentinel,
  }) {
    return NotesBoardState(
      isLoading: isLoading ?? this.isLoading,
      items: items ?? this.items,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
    );
  }
}

const _errorSentinel = Object();
