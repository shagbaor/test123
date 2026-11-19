class DashboardState {
  const DashboardState({this.isLoading = false, this.cards = const []});

  final bool isLoading;
  final List<String> cards;

  DashboardState copyWith({bool? isLoading, List<String>? cards}) {
    return DashboardState(
      isLoading: isLoading ?? this.isLoading,
      cards: cards ?? this.cards,
    );
  }
}
