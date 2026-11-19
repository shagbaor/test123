import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/auth/models/auth_user.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';

abstract class AuthRepository {
  Future<ApiResponse<AuthUser?>> restoreSession();

  Future<ApiResponse<AuthUser>> signInDemo({
    required bool requiresProfileCompletion,
    UserRole role,
  });

  Future<ApiResponse<bool>> verifyDemoEmail();

  Future<ApiResponse<bool>> verifyPhone({
    required String phoneNumber,
    required String code,
  });

  Future<ApiResponse<bool>> resendPhoneCode({
    required String phoneNumber,
  });

  Future<ApiResponse<AuthUser>> completeProfile();

  Future<void> signOut();
}
