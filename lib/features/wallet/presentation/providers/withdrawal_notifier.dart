import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/wallet/models/withdrawal_state.dart';

final AutoDisposeStateNotifierProvider<WithdrawalNotifier, WithdrawalState>
    withdrawalProvider =
    StateNotifierProvider.autoDispose<WithdrawalNotifier, WithdrawalState>(
  (ref) {
    ref.watch(appAuthStateProvider.select((value) => value.status));
    return WithdrawalNotifier(ref);
  },
);

class WithdrawalNotifier extends AuthBoundNotifier<WithdrawalState> {
  WithdrawalNotifier(Ref ref) : super(ref, const WithdrawalState()) {
    initialize();
  }

  @override
  Future<void> onAuthenticated() async {}

  void selectWallet() {
    state = state.copyWith(walletSelected: true);
  }

  void setAmount(double amount) {
    state = state.copyWith(amount: amount);
  }

  void appendPinDigit(String digit) {
    if (state.enteredPin.length < 6) {
      final newPin = state.enteredPin + digit;
      state = state.copyWith(enteredPin: newPin, pinError: null);
    }
  }

  void removePinDigit() {
    if (state.enteredPin.isNotEmpty) {
      final newPin = state.enteredPin.substring(0, state.enteredPin.length - 1);
      state = state.copyWith(enteredPin: newPin, pinError: null);
    }
  }

  void clearEnteredPin() {
    state = state.copyWith(enteredPin: '', pinError: null);
  }

  void savePin(String pin) {
    state = state.copyWith(hasPin: true, pin: pin, enteredPin: '', pinError: null);
  }

  void deletePin() {
    state = state.copyWith(hasPin: false, pin: '', enteredPin: '', pinError: null);
  }

  bool verifyPin(String entered) {
    if (!state.hasPin) return true;
    if (entered == state.pin) {
      state = state.copyWith(enteredPin: '', pinError: null);
      return true;
    } else {
      state = state.copyWith(pinError: 'Incorrect PIN. Please try again.');
      return false;
    }
  }

  void reset() {
    state = const WithdrawalState();
  }
}
