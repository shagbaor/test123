import 'package:flutter/foundation.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';

@immutable
class AppAuthState {
  const AppAuthState({
    this.status = AAuthState.uninitialized,
    this.isSplashAnimationCompleted = false,
    this.pendingEmail,
    this.selectedRole,
    this.availableRoles = const [UserRole.buyer],
    this.hasCompletedBuyerCategorySelection = false,
    this.hasCompletedRiderRegistration = false,
    this.hasCompletedSellerMerchantSelection = false,
  });

  final AAuthState status;
  final bool isSplashAnimationCompleted;
  final String? pendingEmail;
  final UserRole? selectedRole;
  final List<UserRole> availableRoles;
  final bool hasCompletedBuyerCategorySelection;
  final bool hasCompletedRiderRegistration;
  final bool hasCompletedSellerMerchantSelection;

  AppAuthState copyWith({
    AAuthState? status,
    bool? isSplashAnimationCompleted,
    Object? pendingEmail = _pendingEmailSentinel,
    Object? selectedRole = _selectedRoleSentinel,
    List<UserRole>? availableRoles,
    bool? hasCompletedBuyerCategorySelection,
    bool? hasCompletedRiderRegistration,
    bool? hasCompletedSellerMerchantSelection,
  }) {
    return AppAuthState(
      status: status ?? this.status,
      isSplashAnimationCompleted:
          isSplashAnimationCompleted ?? this.isSplashAnimationCompleted,
      pendingEmail: identical(pendingEmail, _pendingEmailSentinel)
          ? this.pendingEmail
          : pendingEmail as String?,
      selectedRole: identical(selectedRole, _selectedRoleSentinel)
          ? this.selectedRole
          : selectedRole as UserRole?,
      availableRoles: availableRoles ?? this.availableRoles,
      hasCompletedBuyerCategorySelection:
          hasCompletedBuyerCategorySelection ??
              this.hasCompletedBuyerCategorySelection,
      hasCompletedRiderRegistration:
          hasCompletedRiderRegistration ??
              this.hasCompletedRiderRegistration,
      hasCompletedSellerMerchantSelection:
          hasCompletedSellerMerchantSelection ??
              this.hasCompletedSellerMerchantSelection,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AppAuthState &&
        other.status == status &&
        other.isSplashAnimationCompleted == isSplashAnimationCompleted &&
        other.pendingEmail == pendingEmail &&
        other.selectedRole == selectedRole &&
        listEquals(other.availableRoles, availableRoles) &&
        other.hasCompletedBuyerCategorySelection ==
            hasCompletedBuyerCategorySelection &&
        other.hasCompletedRiderRegistration ==
            hasCompletedRiderRegistration &&
        other.hasCompletedSellerMerchantSelection ==
            hasCompletedSellerMerchantSelection;
  }

  @override
  int get hashCode => Object.hash(
        status,
        isSplashAnimationCompleted,
        pendingEmail,
        selectedRole,
        Object.hashAll(availableRoles),
        hasCompletedBuyerCategorySelection,
        hasCompletedRiderRegistration,
        hasCompletedSellerMerchantSelection,
      );
}

const _pendingEmailSentinel = Object();
const _selectedRoleSentinel = Object();

enum AAuthState {
  uninitialized,
  bootstrapping,
  authenticated,
  incomplete,
  unauthenticated,
  unverified,
}
