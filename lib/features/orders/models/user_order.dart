import 'package:flutter/foundation.dart';

@immutable
class UserOrder {
  const UserOrder({
    required this.orderId,
    required this.date,
    required this.itemCount,
    required this.status,
    required this.statusStep,
    required this.totalSteps,
    required this.productImages,
    required this.price,
    required this.paymentStatus,
    required this.isPaymentSecured,
    this.participantId,
    this.participantName,
    this.participantAvatar,
  });

  final String orderId;
  final String date;
  final String? participantId;
  final String? participantName;
  final String? participantAvatar;
  final int itemCount;
  final String status;
  final int statusStep;
  final int totalSteps;
  final List<String> productImages;
  final double price;
  final String paymentStatus;
  final bool isPaymentSecured;

  /// Contact actions are available only after the merchant accepts the order.
  bool get isAccepted => {
        'accepted',
        'confirmed',
        'order confirmed',
        'in progress',
        'being prepared',
        'ready for pickup',
        'out for delivery',
        'delivered',
      }.contains(status.trim().toLowerCase());

  UserOrder copyWith({
    String? orderId,
    String? date,
    String? participantId,
    String? participantName,
    String? participantAvatar,
    int? itemCount,
    String? status,
    int? statusStep,
    int? totalSteps,
    List<String>? productImages,
    double? price,
    String? paymentStatus,
    bool? isPaymentSecured,
  }) {
    return UserOrder(
      orderId: orderId ?? this.orderId,
      date: date ?? this.date,
      participantId: participantId ?? this.participantId,
      participantName: participantName ?? this.participantName,
      participantAvatar: participantAvatar ?? this.participantAvatar,
      itemCount: itemCount ?? this.itemCount,
      status: status ?? this.status,
      statusStep: statusStep ?? this.statusStep,
      totalSteps: totalSteps ?? this.totalSteps,
      productImages: productImages ?? this.productImages,
      price: price ?? this.price,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      isPaymentSecured: isPaymentSecured ?? this.isPaymentSecured,
    );
  }
}
