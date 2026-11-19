import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/models/money.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/checkout/models/delivery_details.dart';
import 'package:vorapicks/features/checkout/models/order_summary.dart';
import 'package:vorapicks/features/checkout/models/payment_account.dart';
import 'package:vorapicks/features/checkout/models/payment_method.dart';
import 'package:vorapicks/features/checkout/models/payment_poll_result.dart';
import 'package:vorapicks/features/checkout/models/place_order_result.dart';
import 'package:vorapicks/features/checkout/repo/checkout_repo.dart';

@LazySingleton(as: CheckoutRepository)
class CheckoutRepositoryImpl with BaseRepository implements CheckoutRepository {
  @override
  Future<ApiResponse<DeliveryDetails>> getSavedDeliveryDetails() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      return const DeliveryDetails(
        address: '45 Admiralty Way, Lekki Phase 1, Lagos',
        deliveryTimeSlot: DeliveryTimeSlot.asap,
      );
    });
  }

  @override
  Future<ApiResponse<List<PaymentMethod>>> getPaymentMethods() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      return [
        PaymentMethod(
          id: 'pm-bank',
          type: PaymentMethodType.bankTransfer,
          label: 'Bank Transfer',
          iconAsset: 'bank',
        ),
        PaymentMethod(
          id: 'pm-wallet',
          type: PaymentMethodType.wallet,
          label: 'Vorapicks wallet',
          subtitle: 'Balance: ${24.50.naira}',
          iconAsset: 'wallet',
        ),
      ];
    });
  }

  @override
  Future<ApiResponse<WalletBalance>> getWalletBalance() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      return const WalletBalance(
        amount: Money(amount: 24.50, currency: 'NGN'),
      );
    });
  }

  @override
  Future<ApiResponse<OrderSummary>> getOrderSummary({
    required DeliveryDetails deliveryDetails,
    required String paymentMethodId,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      final methodLabel = paymentMethodId == 'pm-wallet'
          ? 'Vorapicks wallet'
          : 'Bank Transfer';
      return OrderSummary(
        items: const [
          OrderSummaryItem(
            productName: 'Fresh Tomatoes',
            productImage: 'assets/images/tomatoes.png',
            price: Money(amount: 3500),
          ),
          OrderSummaryItem(
            productName: 'Sweet Mangoes',
            productImage: 'assets/images/mangoes.png',
            price: Money(amount: 4000),
          ),
          OrderSummaryItem(
            productName: 'Free Range Eggs',
            productImage: 'assets/images/eggs.png',
            price: Money(amount: 3500),
          ),
        ],
        deliveryAddress: deliveryDetails.address,
        paymentMethodLabel: methodLabel,
        isPaymentProtectionActive: true,
        subtotal: const Money(amount: 11000),
        deliveryFee: const Money(amount: 1000),
        serviceFee: const Money(amount: 250),
        total: const Money(amount: 12250),
      );
    });
  }

  @override
  Future<ApiResponse<List<EscrowBankOption>>> getEscrowBankOptions({
    required Money amount,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      return [
        EscrowBankOption(
          id: 'bank-gt',
          bankName: 'GTBank',
          account: PaymentAccount(
            id: 'pa-gt',
            bankName: 'GTBank',
            accountNumber: '0123456789',
            accountName: 'VORAPICKS ESCROW LTD',
            amountToTransfer: amount,
          ),
        ),
        EscrowBankOption(
          id: 'bank-access',
          bankName: 'Access Bank',
          account: PaymentAccount(
            id: 'pa-access',
            bankName: 'Access Bank',
            accountNumber: '9876543210',
            accountName: 'VORAPICKS ESCROW LTD',
            amountToTransfer: amount,
          ),
          bankColorValue: 0xFFFF383C,
        ),
      ];
    });
  }

  @override
  Future<ApiResponse<PlaceOrderResult>> placeOrder({
    required DeliveryDetails deliveryDetails,
    required String paymentMethodId,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 800));
      return PlaceOrderResult(
        orderId: 'ORD-${Random().nextInt(9999).toString().padLeft(4, '0')}',
        paymentReference: 'REF-${DateTime.now().millisecondsSinceEpoch}',
      );
    });
  }

  @override
  Future<ApiResponse<PaymentPollResult>> pollPaymentStatus({
    required String orderId,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 2500));
      return const PaymentPollResult(status: PaymentStatus.success);
    });
  }

  @override
  Future<ApiResponse<void>> confirmBankTransfer({required String orderId}) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
  }
}
