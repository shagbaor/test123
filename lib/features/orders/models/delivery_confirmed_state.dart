class DeliveryConfirmedState {
  const DeliveryConfirmedState({
    this.isLoading = false,
    this.error,
    this.rating = 0,
    this.reviewText = '',
    this.isSubmittingReview = false,
    this.isReviewSubmitted = false,
  });

  final bool isLoading;
  final String? error;
  final int rating;
  final String reviewText;
  final bool isSubmittingReview;
  final bool isReviewSubmitted;

  DeliveryConfirmedState copyWith({
    bool? isLoading,
    Object? error = _errorSentinel,
    int? rating,
    String? reviewText,
    bool? isSubmittingReview,
    bool? isReviewSubmitted,
  }) {
    return DeliveryConfirmedState(
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
      rating: rating ?? this.rating,
      reviewText: reviewText ?? this.reviewText,
      isSubmittingReview: isSubmittingReview ?? this.isSubmittingReview,
      isReviewSubmitted: isReviewSubmitted ?? this.isReviewSubmitted,
    );
  }
}

const _errorSentinel = Object();
