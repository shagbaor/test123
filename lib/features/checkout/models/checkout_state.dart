import 'package:vorapicks/features/checkout/models/delivery_details.dart';
import 'package:vorapicks/features/checkout/models/order_summary.dart';
import 'package:vorapicks/features/checkout/models/payment_account.dart';
import 'package:vorapicks/features/checkout/models/payment_method.dart';

enum CheckoutStep {
  delivery,
  paymentMethod,
  orderSummary,
  bankTransfer,
  processing,
  success,
  placed,
}

class CheckoutState {
  const CheckoutState({
    this.step = CheckoutStep.delivery,
    this.deliveryDetails,
    this.paymentMethods = const [],
    this.selectedPaymentMethodId,
    this.walletBalance,
    this.orderSummary,
    this.escrowBankOptions = const [],
    this.selectedBankId,
    this.orderId,
    this.paymentReference,
    this.isLoading = false,
    this.isPlacingOrder = false,
    this.isConfirmingTransfer = false,
    this.isPolling = false,
    this.error,
  });

  final CheckoutStep step;
  final DeliveryDetails? deliveryDetails;

  // Payment method selection
  final List<PaymentMethod> paymentMethods;
  final String? selectedPaymentMethodId;
  final WalletBalance? walletBalance;

  // Order summary
  final OrderSummary? orderSummary;

  // Bank transfer
  final List<EscrowBankOption> escrowBankOptions;
  final String? selectedBankId;

  // Order placement result
  final String? orderId;
  final String? paymentReference;

  // Loading states
  final bool isLoading;
  final bool isPlacingOrder;
  final bool isConfirmingTransfer;
  final bool isPolling;
  final String? error;

  PaymentMethod? get selectedPaymentMethod =>
      paymentMethods.where((m) => m.id == selectedPaymentMethodId).firstOrNull;

  EscrowBankOption? get selectedBank =>
      escrowBankOptions.where((b) => b.id == selectedBankId).firstOrNull;

  CheckoutState copyWith({
    CheckoutStep? step,
    DeliveryDetails? deliveryDetails,
    List<PaymentMethod>? paymentMethods,
    String? selectedPaymentMethodId,
    WalletBalance? walletBalance,
    OrderSummary? orderSummary,
    List<EscrowBankOption>? escrowBankOptions,
    String? selectedBankId,
    String? orderId,
    String? paymentReference,
    bool? isLoading,
    bool? isPlacingOrder,
    bool? isConfirmingTransfer,
    bool? isPolling,
    Object? error = _errorSentinel,
  }) => CheckoutState(
    step: step ?? this.step,
    deliveryDetails: deliveryDetails ?? this.deliveryDetails,
    paymentMethods: paymentMethods ?? this.paymentMethods,
    selectedPaymentMethodId:
        selectedPaymentMethodId ?? this.selectedPaymentMethodId,
    walletBalance: walletBalance ?? this.walletBalance,
    orderSummary: orderSummary ?? this.orderSummary,
    escrowBankOptions: escrowBankOptions ?? this.escrowBankOptions,
    selectedBankId: selectedBankId ?? this.selectedBankId,
    orderId: orderId ?? this.orderId,
    paymentReference: paymentReference ?? this.paymentReference,
    isLoading: isLoading ?? this.isLoading,
    isPlacingOrder: isPlacingOrder ?? this.isPlacingOrder,
    isConfirmingTransfer: isConfirmingTransfer ?? this.isConfirmingTransfer,
    isPolling: isPolling ?? this.isPolling,
    error: identical(error, _errorSentinel) ? this.error : error as String?,
  );
}

const _errorSentinel = Object();
