import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/core/models/money.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/checkout/models/checkout_state.dart';
import 'package:vorapicks/features/checkout/models/delivery_details.dart';
import 'package:vorapicks/features/checkout/models/payment_method.dart';
import 'package:vorapicks/features/checkout/models/payment_poll_result.dart';
import 'package:vorapicks/features/checkout/repo/checkout_repo.dart';

final checkoutProvider = StateNotifierProvider<CheckoutNotifier, CheckoutState>(
  (ref) {
    ref.watch(appAuthStateProvider.select((value) => value.status));
    return CheckoutNotifier(locator<CheckoutRepository>(), ref);
  },
);

class CheckoutNotifier extends AuthBoundNotifier<CheckoutState> {
  CheckoutNotifier(this._repo, Ref ref) : super(ref, const CheckoutState()) {
    initialize();
  }

  final CheckoutRepository _repo;
  Timer? _successTimer;

  @override
  Future<void> onAuthenticated() async {
    await loadDeliveryDetails();
  }

  // --- Delivery ---

  Future<void> loadDeliveryDetails() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getSavedDeliveryDetails();
    if (result.success) {
      state = state.copyWith(
        isLoading: false,
        deliveryDetails: result.data,
      );
    } else {
      state = state.copyWith(isLoading: false, error: result.error?.message);
    }
  }

  void updateAddress(String address) {
    final current = state.deliveryDetails;
    if (current == null) {
      state = state.copyWith(
        deliveryDetails: DeliveryDetails(
          address: address,
          deliveryTimeSlot: DeliveryTimeSlot.asap,
        ),
      );
    } else {
      state = state.copyWith(
        deliveryDetails: current.copyWith(address: address),
      );
    }
  }

  bool validateDeliveryDetails() {
    final address = state.deliveryDetails?.address.trim();
    if (address == null || address.isEmpty) {
      state = state.copyWith(error: 'Please enter a delivery address');
      return false;
    }
    state = state.copyWith(error: null);
    return true;
  }

  void selectTimeSlot(DeliveryTimeSlot slot) {
    final current = state.deliveryDetails;
    if (current != null) {
      state = state.copyWith(
        deliveryDetails: current.copyWith(deliveryTimeSlot: slot),
      );
    }
  }

  void updateNote(String note) {
    final current = state.deliveryDetails;
    if (current != null) {
      state = state.copyWith(
        deliveryDetails: current.copyWith(
          deliveryNote: note.length > 200 ? note.substring(0, 200) : note,
        ),
      );
    }
  }

  // --- Payment Methods ---

  Future<void> loadPaymentMethods() async {
    state = state.copyWith(isLoading: true, error: null);
    final methodsResult = await _repo.getPaymentMethods();
    final balanceResult = await _repo.getWalletBalance();
    state = state.copyWith(
      isLoading: false,
      paymentMethods: methodsResult.data ?? const [],
      walletBalance: balanceResult.data,
      error: methodsResult.error?.message,
    );
  }

  void selectPaymentMethod(String methodId) {
    state = state.copyWith(selectedPaymentMethodId: methodId);
  }

  // --- Order Summary ---

  Future<void> loadOrderSummary() async {
    final delivery = state.deliveryDetails;
    final methodId = state.selectedPaymentMethodId;
    if (delivery == null || methodId == null) return;

    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getOrderSummary(
      deliveryDetails: delivery,
      paymentMethodId: methodId,
    );
    if (result.success) {
      state = state.copyWith(isLoading: false, orderSummary: result.data);
    } else {
      state = state.copyWith(isLoading: false, error: result.error?.message);
    }
  }

  // --- Place Order ---

  Future<void> placeOrder() async {
    final delivery = state.deliveryDetails;
    final methodId = state.selectedPaymentMethodId;
    if (delivery == null || methodId == null) return;

    state = state.copyWith(isPlacingOrder: true, error: null);
    final result = await _repo.placeOrder(
      deliveryDetails: delivery,
      paymentMethodId: methodId,
    );

    if (result.success && result.data != null) {
      state = state.copyWith(
        isPlacingOrder: false,
        orderId: result.data!.orderId,
        paymentReference: result.data!.paymentReference,
      );

      if (state.selectedPaymentMethod?.type == PaymentMethodType.bankTransfer) {
        await loadEscrowBankOptions();
        state = state.copyWith(step: CheckoutStep.bankTransfer);
      } else {
        state = state.copyWith(step: CheckoutStep.processing);
        await startPolling();
      }
    } else {
      state = state.copyWith(
        isPlacingOrder: false,
        error: result.error?.message,
      );
    }
  }

  // --- Bank Transfer ---

  Future<void> loadEscrowBankOptions() async {
    final total = state.orderSummary?.total ?? const Money(amount: 0);
    final result = await _repo.getEscrowBankOptions(amount: total);
    if (result.success && result.data != null) {
      final options = result.data!;
      state = state.copyWith(
        escrowBankOptions: options,
        selectedBankId: options.first.id,
      );
    }
  }

  void selectBank(String bankId) {
    state = state.copyWith(selectedBankId: bankId);
  }

  Future<void> confirmTransfer() async {
    final orderId = state.orderId;
    if (orderId == null) return;

    state = state.copyWith(isConfirmingTransfer: true, error: null);
    final result = await _repo.confirmBankTransfer(orderId: orderId);
    if (result.success) {
      state = state.copyWith(
        isConfirmingTransfer: false,
        step: CheckoutStep.processing,
      );
      await startPolling();
    } else {
      state = state.copyWith(
        isConfirmingTransfer: false,
        error: result.error?.message,
      );
    }
  }

  // --- Polling & Completion ---

  Future<void> startPolling() async {
    final orderId = state.orderId;
    if (orderId == null) return;

    state = state.copyWith(isPolling: true, error: null);
    final result = await _repo.pollPaymentStatus(orderId: orderId);
    if (result.success && result.data != null) {
      if (result.data!.status == PaymentStatus.success) {
        state = state.copyWith(isPolling: false, step: CheckoutStep.success);
      } else {
        state = state.copyWith(
          isPolling: false,
          error: 'Payment processing failed. Please try again.',
        );
      }
    } else {
      state = state.copyWith(
        isPolling: false,
        error: result.error?.message,
      );
    }
  }

  void markSuccess() {
    state = state.copyWith(step: CheckoutStep.success);
  }

  void markPlaced() {
    _successTimer?.cancel();
    _successTimer = Timer(const Duration(seconds: 2), () {
      state = state.copyWith(step: CheckoutStep.placed);
    });
  }

  @override
  void dispose() {
    _successTimer?.cancel();
    super.dispose();
  }
}
