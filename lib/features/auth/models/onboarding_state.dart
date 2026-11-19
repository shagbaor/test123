import 'package:flutter/foundation.dart';

@immutable
class OnboardingState {
  const OnboardingState({
    this.currentPage = 0,
    this.totalPages = 3,
  });

  final int currentPage;
  final int totalPages;

  bool get isFirstPage => currentPage == 0;
  bool get isLastPage => currentPage == totalPages - 1;

  OnboardingState copyWith({
    int? currentPage,
    int? totalPages,
  }) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is OnboardingState &&
        other.currentPage == currentPage &&
        other.totalPages == totalPages;
  }

  @override
  int get hashCode => Object.hash(currentPage, totalPages);
}
