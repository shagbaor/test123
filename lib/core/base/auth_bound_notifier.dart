import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/features/auth/models/app_auth_state.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';

abstract class AuthBoundNotifier<S> extends StateNotifier<S> {
  AuthBoundNotifier(this.ref, this.initialState) : super(initialState);

  final Ref ref;
  final S initialState;

  bool get isAuthenticated {
    final status = ref.read(appAuthStateProvider).status;
    return status == AAuthState.authenticated ||
        status == AAuthState.incomplete;
  }

  FutureOr<void> initialize() async {
    if (isAuthenticated) {
      await onAuthenticated();
      return;
    }

    resetState();
  }

  FutureOr<void> onAuthenticated();

  @protected
  void resetState() {
    state = initialState;
  }
}
