import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/wallet/models/add_money_state.dart';

final AutoDisposeStateNotifierProvider<AddMoneyNotifier, AddMoneyState> addMoneyProvider =
    StateNotifierProvider.autoDispose<AddMoneyNotifier, AddMoneyState>((ref) {
      ref.watch(appAuthStateProvider.select((value) => value.status));
      return AddMoneyNotifier(ref);
    });

class AddMoneyNotifier extends AuthBoundNotifier<AddMoneyState> {
  AddMoneyNotifier(Ref ref) : super(ref, const AddMoneyState()) {
    initialize();
  }

  @override
  Future<void> onAuthenticated() async {}

  void selectPaymentMethod(PaymentMethod method) {
    state = state.copyWith(selectedPaymentMethod: method);
  }

  void selectPresetAmount(double amount) {
    state = state.copyWith(
      selectedAmount: amount,
      customAmount: null,
    );
  }

  void setCustomAmount(double amount) {
    state = state.copyWith(
      customAmount: amount,
      selectedAmount: null,
    );
  }

  void selectBank(BankOption bank) {
    state = state.copyWith(selectedBank: bank);
  }

  void clearSelection() {
    state = const AddMoneyState();
  }
}
