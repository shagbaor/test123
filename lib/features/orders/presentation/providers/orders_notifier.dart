import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/current_role_provider.dart';
import 'package:vorapicks/features/orders/models/orders_state.dart';
import 'package:vorapicks/features/orders/repo/orders_repo.dart';

final ordersProvider = StateNotifierProvider<OrdersNotifier, OrdersState>((
  ref,
) {
  ref.watch(appAuthStateProvider.select((value) => value.status));
  final role = ref.watch(currentRoleProvider);
  return OrdersNotifier(locator<OrdersRepository>(), ref, role);
});

class OrdersNotifier extends AuthBoundNotifier<OrdersState> {
  OrdersNotifier(this._repo, Ref ref, this._role)
    : super(ref, const OrdersState()) {
    initialize();
  }

  final OrdersRepository _repo;
  final UserRole _role;
  Timer? _redirectTimer;

  @override
  Future<void> onAuthenticated() async {
    await loadOrders();
  }

  Future<void> loadOrders() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getUserOrders();
    state = state.copyWith(
      isLoading: false,
      orders: result.data ?? const [],
      error: result.error?.message,
    );
  }

  Future<void> loadOrder(String orderId) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getOrderDetails(orderId: orderId, role: _role);
    state = state.copyWith(
      isLoading: false,
      result: result.data,
      error: result.error?.message,
    );
  }

  void startRedirectTimer() {
    state = state.copyWith(isRedirecting: true);
    _redirectTimer?.cancel();
    _redirectTimer = Timer(const Duration(milliseconds: 2500), () {
      state = state.copyWith(shouldRedirect: true);
    });
  }

  @override
  void dispose() {
    _redirectTimer?.cancel();
    super.dispose();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, error: null);
    final orderId = state.result?.orderId;
    if (orderId != null) {
      final orderResult = await _repo.getOrderDetails(orderId: orderId, role: _role);
      final listResult = await _repo.getUserOrders();
      state = state.copyWith(
        isLoading: false,
        result: orderResult.data,
        orders: listResult.data ?? const [],
        error: orderResult.error?.message ?? listResult.error?.message,
      );
    } else {
      await loadOrders();
    }
  }
}
