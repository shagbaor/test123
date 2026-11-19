import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/wallet/models/saved_payment_method.dart';
import 'package:vorapicks/features/wallet/models/saved_payment_methods_state.dart';
import 'package:vorapicks/features/wallet/repo/wallet_repo.dart';

final StateNotifierProvider<SavedPaymentMethodsNotifier,
    SavedPaymentMethodsState> savedPaymentMethodsProvider =
    StateNotifierProvider<SavedPaymentMethodsNotifier,
        SavedPaymentMethodsState>((ref) {
  ref.watch(appAuthStateProvider.select((value) => value.status));
  return SavedPaymentMethodsNotifier(locator<WalletRepository>(), ref);
});

class SavedPaymentMethodsNotifier
    extends AuthBoundNotifier<SavedPaymentMethodsState> {
  SavedPaymentMethodsNotifier(this._repo, Ref ref)
      : super(ref, const SavedPaymentMethodsState()) {
    initialize();
  }

  final WalletRepository _repo;

  @override
  Future<void> onAuthenticated() async {
    await refresh();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getSavedPaymentMethods();
    state = state.copyWith(
      isLoading: false,
      methods: result.data ?? const [],
      error: result.error?.message,
    );
  }

  Future<void> setDefault(String id) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.setDefaultPaymentMethod(id);
    state = state.copyWith(
      isLoading: false,
      methods: result.data ?? state.methods,
      error: result.error?.message,
    );
  }

  Future<void> remove(String id) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.removePaymentMethod(id);
    state = state.copyWith(
      isLoading: false,
      methods: result.data ?? state.methods,
      error: result.error?.message,
    );
  }

  Future<void> add(SavedPaymentMethod method) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.addPaymentMethod(method);
    state = state.copyWith(
      isLoading: false,
      methods: result.data ?? state.methods,
      error: result.error?.message,
    );
  }

  Future<void> addCard() async {
    final randomDigits = 1000 + (DateTime.now().millisecond * 9) % 9000;
    final newMethod = SavedPaymentMethod(
      id: 'card_${DateTime.now().millisecondsSinceEpoch}',
      type: SavedPaymentMethodType.visa,
      name: 'Adaeze Okonkwo',
      number: '•••• •••• $randomDigits',
      expiry: 'Expires 12/29',
    );
    await add(newMethod);
  }
}
