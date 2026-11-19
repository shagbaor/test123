import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/user_profile_provider.dart';

final currentRoleProvider = Provider<UserRole>((ref) {
  final authState = ref.watch(appAuthStateProvider);
  if (authState.selectedRole != null) {
    return authState.selectedRole!;
  }

  final userProfile = ref.watch(userProfileProvider);
  if (userProfile != null) {
    return userProfile.role;
  }

  return UserRole.buyer;
});

final availableRolesProvider = Provider<List<UserRole>>((ref) {
  final authState = ref.watch(appAuthStateProvider);
  if (authState.availableRoles.isNotEmpty) {
    return authState.availableRoles;
  }

  final userProfile = ref.watch(userProfileProvider);
  return userProfile?.availableRoles ?? [UserRole.buyer];
});
