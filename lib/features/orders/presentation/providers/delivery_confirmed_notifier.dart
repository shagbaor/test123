import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/orders/models/delivery_confirmed_state.dart';
import 'package:vorapicks/features/orders/repo/orders_repo.dart';

final deliveryConfirmedProvider = StateNotifierProvider.family.autoDispose<
  DeliveryConfirmedNotifier,
  DeliveryConfirmedState,
  String
>((ref, orderId) {
  ref.watch(appAuthStateProvider.select((value) => value.status));
  return DeliveryConfirmedNotifier(locator<OrdersRepository>(), orderId, ref);
});

class DeliveryConfirmedNotifier extends AuthBoundNotifier<DeliveryConfirmedState> {
  DeliveryConfirmedNotifier(this._repo, this.orderId, Ref ref)
    : super(ref, const DeliveryConfirmedState()) {
    initialize();
  }

  final OrdersRepository _repo;
  final String orderId;

  @override
  Future<void> onAuthenticated() async {
    // No initial actions needed
  }

  void updateRating(int rating) {
    state = state.copyWith(rating: rating);
  }

  void updateReviewText(String text) {
    state = state.copyWith(reviewText: text);
  }

  Future<bool> submitReview() async {
    state = state.copyWith(isSubmittingReview: true, error: null);
    final result = await _repo.submitOrderReview(
      orderId: orderId,
      rating: state.rating,
      comment: state.reviewText,
    );
    if (result.success) {
      state = state.copyWith(
        isSubmittingReview: false,
        isReviewSubmitted: true,
      );
      return true;
    } else {
      state = state.copyWith(
        isSubmittingReview: false,
        error: result.error?.message ?? 'Failed to submit review',
      );
      return false;
    }
  }
}
