import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/wallet/models/enter_withdrawal_pin_state.dart';
import 'package:vorapicks/features/wallet/presentation/providers/withdrawal_notifier.dart';
import 'package:vorapicks/features/wallet/repo/wallet_repo.dart';

final enterWithdrawalPinProvider =
    StateNotifierProvider.autoDispose<EnterWithdrawalPinNotifier, EnterWithdrawalPinState>((ref) {
      ref.watch(appAuthStateProvider.select((value) => value.status));
      return EnterWithdrawalPinNotifier(locator<WalletRepository>(), ref);
    });

class EnterWithdrawalPinNotifier extends AuthBoundNotifier<EnterWithdrawalPinState> {
  EnterWithdrawalPinNotifier(this._repo, Ref ref) : super(ref, const EnterWithdrawalPinState()) {
    initialize();
  }

  final WalletRepository _repo;

  @override
  Future<void> onAuthenticated() async {}

  void appendDigit(String digit) {
    if (state.enteredPin.length < 6) {
      final updated = state.enteredPin + digit;
      state = state.copyWith(enteredPin: updated, error: null);
    }
  }

  void removeDigit() {
    if (state.enteredPin.isNotEmpty) {
      final updated = state.enteredPin.substring(0, state.enteredPin.length - 1);
      state = state.copyWith(enteredPin: updated, error: null);
    }
  }

  bool verifyPin() {
    final isCorrect = ref.read(withdrawalProvider.notifier).verifyPin(state.enteredPin);
    if (!isCorrect) {
      state = state.copyWith(error: 'Incorrect PIN. Please try again.');
    }
    return isCorrect;
  }
}

