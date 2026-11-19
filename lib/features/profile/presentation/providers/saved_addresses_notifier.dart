import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/profile/models/saved_address.dart';
import 'package:vorapicks/features/profile/models/saved_addresses_state.dart';
import 'package:vorapicks/features/profile/repo/profile_repo.dart';

final AutoDisposeStateNotifierProvider<SavedAddressesNotifier, SavedAddressesState>
    savedAddressesProvider = StateNotifierProvider.autoDispose<
        SavedAddressesNotifier, SavedAddressesState>((ref) {
  ref.watch(appAuthStateProvider.select((value) => value.status));
  return SavedAddressesNotifier(locator<ProfileRepository>(), ref);
});

class SavedAddressesNotifier extends AuthBoundNotifier<SavedAddressesState> {
  SavedAddressesNotifier(this._repo, Ref ref) : super(ref, const SavedAddressesState()) {
    initialize();
  }

  final ProfileRepository _repo;

  @override
  Future<void> onAuthenticated() async {
    await refresh();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getSavedAddresses();
    state = state.copyWith(
      isLoading: false,
      addresses: result.data ?? const [],
      error: result.error?.message,
    );
  }

  Future<bool> addAddress(SavedAddress address) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.addSavedAddress(address);
    if (result.success) {
      state = state.copyWith(
        isLoading: false,
        addresses: result.data ?? state.addresses,
      );
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.error?.message,
      );
      return false;
    }
  }

  Future<bool> editAddress(SavedAddress address) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.updateSavedAddress(address);
    if (result.success) {
      state = state.copyWith(
        isLoading: false,
        addresses: result.data ?? state.addresses,
      );
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.error?.message,
      );
      return false;
    }
  }

  Future<void> deleteAddress(String id) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.removeSavedAddress(id);
    state = state.copyWith(
      isLoading: false,
      addresses: result.data ?? state.addresses,
      error: result.error?.message,
    );
  }

  Future<void> setDefault(String id) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.setDefaultAddress(id);
    state = state.copyWith(
      isLoading: false,
      addresses: result.data ?? state.addresses,
      error: result.error?.message,
    );
  }
}
