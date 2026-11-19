import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/features/auth/models/app_auth_state.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';

enum AppFlowDestination {
  splash,
  onboarding,
  roleSelection,
  buyerCategorySelection,
  riderRegistration,
  sellerMerchantType,
  dashboard,
  accountSetup,
  emailVerification,
}

class ResolvedAppFlow {
  const ResolvedAppFlow({
    required this.destination,
    this.pendingEmail,
    this.selectedRole,
  });

  final AppFlowDestination destination;
  final String? pendingEmail;
  final UserRole? selectedRole;

  bool get canAccessProtectedRoutes =>
      destination == AppFlowDestination.dashboard ||
      destination == AppFlowDestination.buyerCategorySelection ||
      destination == AppFlowDestination.riderRegistration ||
      destination == AppFlowDestination.sellerMerchantType ||
      destination == AppFlowDestination.accountSetup;
}

class AppFlowResolver {
  const AppFlowResolver();

  ResolvedAppFlow resolve(AppAuthState state) {
    if (!state.isSplashAnimationCompleted ||
        state.status == AAuthState.uninitialized) {
      return const ResolvedAppFlow(destination: AppFlowDestination.splash);
    }

    switch (state.status) {
      case AAuthState.uninitialized:
        return const ResolvedAppFlow(destination: AppFlowDestination.splash);
      case AAuthState.bootstrapping:
      case AAuthState.authenticated:
        if (_needsRoleSelection(state)) {
          return ResolvedAppFlow(
            destination: AppFlowDestination.roleSelection,
            selectedRole: state.selectedRole,
          );
        }
        final activeRole = state.selectedRole ?? _defaultRole(state);
        if (activeRole == UserRole.buyer &&
            !state.hasCompletedBuyerCategorySelection) {
          return ResolvedAppFlow(
            destination: AppFlowDestination.buyerCategorySelection,
            selectedRole: activeRole,
          );
        }
        if (activeRole == UserRole.rider &&
            !state.hasCompletedRiderRegistration) {
          return ResolvedAppFlow(
            destination: AppFlowDestination.riderRegistration,
            selectedRole: activeRole,
          );
        }
        if (activeRole == UserRole.seller &&
            !state.hasCompletedSellerMerchantSelection) {
          return ResolvedAppFlow(
            destination: AppFlowDestination.sellerMerchantType,
            selectedRole: activeRole,
          );
        }
        return ResolvedAppFlow(
          destination: AppFlowDestination.dashboard,
          selectedRole: activeRole,
        );
      case AAuthState.incomplete:
        return const ResolvedAppFlow(
          destination: AppFlowDestination.accountSetup,
        );
      case AAuthState.unauthenticated:
        return const ResolvedAppFlow(
          destination: AppFlowDestination.onboarding,
        );
      case AAuthState.unverified:
        return ResolvedAppFlow(
          destination: AppFlowDestination.emailVerification,
          pendingEmail: state.pendingEmail,
        );
    }
  }

  bool _needsRoleSelection(AppAuthState state) {
    return state.availableRoles.length > 1 && state.selectedRole == null;
  }

  UserRole _defaultRole(AppAuthState state) {
    if (state.selectedRole != null) return state.selectedRole!;
    if (state.availableRoles.contains(UserRole.buyer)) return UserRole.buyer;
    return state.availableRoles.first;
  }
}

final appFlowResolverProvider = Provider<AppFlowResolver>(
  (ref) => const AppFlowResolver(),
);
