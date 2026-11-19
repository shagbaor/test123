import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/orders/models/track_order_state.dart';
import 'package:vorapicks/features/orders/models/user_order.dart';
import 'package:vorapicks/features/orders/repo/orders_repo.dart';

final AutoDisposeStateNotifierProviderFamily<
  TrackOrderNotifier,
  TrackOrderState,
  String
>
trackOrderProvider = StateNotifierProvider.family
    .autoDispose<TrackOrderNotifier, TrackOrderState, String>((ref, orderId) {
      ref.watch(appAuthStateProvider.select((value) => value.status));
      return TrackOrderNotifier(locator<OrdersRepository>(), orderId, ref);
    });

class TrackOrderNotifier extends AuthBoundNotifier<TrackOrderState> {
  TrackOrderNotifier(this._repo, this.orderId, Ref ref)
    : super(ref, const TrackOrderState()) {
    initialize();
  }

  final OrdersRepository _repo;
  final String orderId;

  @override
  Future<void> onAuthenticated() async {
    await loadOrderDetails();
  }

  Future<void> loadOrderDetails() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getOrderById(orderId: orderId);
    if (result.success && result.data != null) {
      state = state.copyWith(isLoading: false, order: result.data);
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.error?.message ?? 'Failed to load order details',
      );
    }
  }

  Future<bool> confirmDelivery() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.confirmDelivery(orderId: orderId);
    if (result.success) {
      final updatedOrder = state.order?.copyWith(
        status: 'Delivered',
        statusStep: 6,
        paymentStatus: 'Payment Released',
        isPaymentSecured: false,
      );
      state = state.copyWith(
        isLoading: false,
        order: updatedOrder,
        isDeliveryConfirmed: true,
      );
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.error?.message ?? 'Failed to confirm delivery',
      );
      return false;
    }
  }
}
