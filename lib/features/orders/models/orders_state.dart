import 'package:vorapicks/features/orders/models/order_placement_result.dart';
import 'package:vorapicks/features/orders/models/user_order.dart';

class OrdersState {
  const OrdersState({
    this.orders = const [],
    this.result,
    this.isLoading = false,
    this.isRedirecting = false,
    this.shouldRedirect = false,
    this.error,
  });

  final List<UserOrder> orders;
  final OrderPlacementResult? result;
  final bool isLoading;
  final bool isRedirecting;
  final bool shouldRedirect;
  final String? error;

  OrdersState copyWith({
    List<UserOrder>? orders,
    OrderPlacementResult? result,
    bool? isLoading,
    bool? isRedirecting,
    bool? shouldRedirect,
    Object? error = _errorSentinel,
  }) => OrdersState(
    orders: orders ?? this.orders,
    result: result ?? this.result,
    isLoading: isLoading ?? this.isLoading,
    isRedirecting: isRedirecting ?? this.isRedirecting,
    shouldRedirect: shouldRedirect ?? this.shouldRedirect,
    error: identical(error, _errorSentinel) ? this.error : error as String?,
  );
}

const _errorSentinel = Object();
