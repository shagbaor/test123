import 'package:vorapicks/features/orders/models/user_order.dart';

class TrackOrderState {
  const TrackOrderState({
    this.order,
    this.isLoading = false,
    this.error,
    this.isDeliveryConfirmed = false,
  });

  final UserOrder? order;
  final bool isLoading;
  final String? error;
  final bool isDeliveryConfirmed;

  TrackOrderState copyWith({
    UserOrder? order,
    bool? isLoading,
    Object? error = _errorSentinel,
    bool? isDeliveryConfirmed,
  }) {
    return TrackOrderState(
      order: order ?? this.order,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
      isDeliveryConfirmed: isDeliveryConfirmed ?? this.isDeliveryConfirmed,
    );
  }
}

const _errorSentinel = Object();
