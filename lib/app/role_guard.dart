import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/app_flow.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/current_role_provider.dart';

class RoleGuard extends AutoRouteGuard {
  RoleGuard(this.ref, this.requiredRoles);

  final Ref ref;
  final Set<UserRole> requiredRoles;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final authState = ref.read(appAuthStateProvider);
    final flow = ref.read(appFlowResolverProvider).resolve(authState);

    if (!flow.canAccessProtectedRoutes) {
      router.replaceAll(buildStackForFlow(flow));
      resolver.next(false);
      return;
    }

    final currentRole = ref.read(currentRoleProvider);
    if (!requiredRoles.contains(currentRole)) {
      router.replaceAll(buildStackForFlow(flow));
      resolver.next(false);
      return;
    }

    resolver.next();
  }
}
