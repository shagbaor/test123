import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/wallet/models/create_withdrawal_pin_state.dart';
import 'package:vorapicks/features/wallet/presentation/providers/withdrawal_notifier.dart';
import 'package:vorapicks/features/wallet/repo/wallet_repo.dart';

final createWithdrawalPinProvider =
    StateNotifierProvider.autoDispose<CreateWithdrawalPinNotifier, CreateWithdrawalPinState>((ref) {
      ref.watch(appAuthStateProvider.select((value) => value.status));
      return CreateWithdrawalPinNotifier(locator<WalletRepository>(), ref);
    });

class CreateWithdrawalPinNotifier extends AuthBoundNotifier<CreateWithdrawalPinState> {
  CreateWithdrawalPinNotifier(this._repo, Ref ref) : super(ref, const CreateWithdrawalPinState()) {
    initialize();
  }

  final WalletRepository _repo;

  @override
  Future<void> onAuthenticated() async {}

  void appendDigit(String digit) {
    if (state.isConfirmStep) {
      if (state.confirmPin.length < 6) {
        state = state.copyWith(confirmPin: state.confirmPin + digit, error: null);
      }
    } else {
      if (state.pin.length < 6) {
        state = state.copyWith(pin: state.pin + digit, error: null);
      }
    }
  }

  void removeDigit() {
    if (state.isConfirmStep) {
      if (state.confirmPin.isNotEmpty) {
        state = state.copyWith(
          confirmPin: state.confirmPin.substring(0, state.confirmPin.length - 1),
          error: null,
        );
      }
    } else {
      if (state.pin.isNotEmpty) {
        state = state.copyWith(
          pin: state.pin.substring(0, state.pin.length - 1),
          error: null,
        );
      }
    }
  }

  bool proceedNextStep() {
    if (!state.isConfirmStep) {
      if (state.pin.length == 6) {
        state = state.copyWith(isConfirmStep: true, error: null);
        return false;
      } else {
        state = state.copyWith(error: 'PIN must be 6 digits.');
        return false;
      }
    } else {
      if (state.confirmPin == state.pin) {
        ref.read(withdrawalProvider.notifier).savePin(state.pin);
        return true;
      } else {
        state = state.copyWith(error: 'PINs do not match. Try again.');
        return false;
      }
    }
  }
}

