import 'package:vorapicks/core/models/money.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/checkout/models/delivery_details.dart';
import 'package:vorapicks/features/checkout/models/order_summary.dart';
import 'package:vorapicks/features/checkout/models/payment_account.dart';
import 'package:vorapicks/features/checkout/models/payment_method.dart';
import 'package:vorapicks/features/checkout/models/payment_poll_result.dart';
import 'package:vorapicks/features/checkout/models/place_order_result.dart';

abstract class CheckoutRepository {
  Future<ApiResponse<DeliveryDetails>> getSavedDeliveryDetails();
  Future<ApiResponse<List<PaymentMethod>>> getPaymentMethods();
  Future<ApiResponse<WalletBalance>> getWalletBalance();
  Future<ApiResponse<OrderSummary>> getOrderSummary({
    required DeliveryDetails deliveryDetails,
    required String paymentMethodId,
  });
  Future<ApiResponse<List<EscrowBankOption>>> getEscrowBankOptions({
    required Money amount,
  });
  Future<ApiResponse<PlaceOrderResult>> placeOrder({
    required DeliveryDetails deliveryDetails,
    required String paymentMethodId,
  });
  Future<ApiResponse<PaymentPollResult>> pollPaymentStatus({
    required String orderId,
  });
  Future<ApiResponse<void>> confirmBankTransfer({required String orderId});
}
