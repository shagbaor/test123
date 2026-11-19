import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/app_flow.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/features/auth/models/app_auth_state.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';

class AuthObserver extends ConsumerWidget {
  const AuthObserver({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AppAuthState>(appAuthStateProvider, (previous, next) {
      if (previous == next) {
        return;
      }

      final flow = ref.read(appFlowResolverProvider).resolve(next);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(appRouterProvider).replaceAll(buildStackForFlow(flow));
      });
    });

    return child;
  }
}
