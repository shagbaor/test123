import 'package:flutter/foundation.dart';
import 'package:vorapicks/features/profile/models/saved_address.dart';

@immutable
class SavedAddressesState {
  const SavedAddressesState({
    this.addresses = const [],
    this.isLoading = false,
    this.error,
  });

  final List<SavedAddress> addresses;
  final bool isLoading;
  final String? error;

  SavedAddressesState copyWith({
    List<SavedAddress>? addresses,
    bool? isLoading,
    Object? error = _sentinel,
  }) {
    return SavedAddressesState(
      addresses: addresses ?? this.addresses,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error as String?,
    );
  }
}

const _sentinel = Object();
