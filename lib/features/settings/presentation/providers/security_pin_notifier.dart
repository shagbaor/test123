import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/settings/models/security_pin_state.dart';

final securityPinProvider =
    StateNotifierProvider.autoDispose<SecurityPinNotifier, SecurityPinState>((ref) {
      ref.watch(appAuthStateProvider.select((value) => value.status));
      return SecurityPinNotifier(ref);
    });

class SecurityPinNotifier extends AuthBoundNotifier<SecurityPinState> {
  SecurityPinNotifier(Ref ref) : super(ref, const SecurityPinState()) {
    initialize();
  }

  @override
  Future<void> onAuthenticated() async {
    await refresh();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, error: null);
    await Future<void>.delayed(const Duration(milliseconds: 150));
    state = state.copyWith(isLoading: false);
  }
}
