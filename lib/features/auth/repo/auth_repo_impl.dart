import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/core/services/app_storage_service.dart';
import 'package:vorapicks/features/auth/models/auth_user.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/repo/auth_repo.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl with BaseRepository implements AuthRepository {
  AuthRepositoryImpl(this._storage);

  final AppStorageService _storage;

  @override
  Future<ApiResponse<AuthUser?>> restoreSession() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 600));
      final userJson = await _storage.getUser();
      if (userJson == null) {
        return null;
      }

      return AuthUser.fromJson(jsonDecode(userJson) as Map<String, dynamic>);
    });
  }

  @override
  Future<ApiResponse<AuthUser>> signInDemo({
    required bool requiresProfileCompletion,
    UserRole role = UserRole.buyer,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 500));

      final allRoles = [UserRole.buyer, UserRole.seller, UserRole.rider];

      final user = AuthUser(
        id: 'demo-user',
        email: 'hello@samdev.dev',
        displayName: requiresProfileCompletion
            ? 'Setup Needed'
            : 'Template Owner',
        requiresProfileCompletion: requiresProfileCompletion,
        role: role,
        availableRoles: allRoles,
      );

      await _storage.setToken('demo-token');
      await _storage.saveUser(user.encode());
      return user;
    });
  }

  @override
  Future<ApiResponse<bool>> verifyDemoEmail() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      await _storage.delete(key: 'pending_verification_email');
      return true;
    });
  }

  @override
  Future<ApiResponse<bool>> verifyPhone({
    required String phoneNumber,
    required String code,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 600));
      if (code == '2595' || code == '1234' || code == '0000') {
        return true;
      }
      throw Exception('Invalid verification code. Try "2595".');
    });
  }

  @override
  Future<ApiResponse<bool>> resendPhoneCode({
    required String phoneNumber,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      return true;
    });
  }

  @override
  Future<ApiResponse<AuthUser>> completeProfile() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      final userJson = await _storage.getUser();
      final current = AuthUser.fromJson(
        jsonDecode(userJson ?? '{}') as Map<String, dynamic>,
      );
      final updated = current.copyWith(
        displayName: 'Template Owner',
        requiresProfileCompletion: false,
      );
      await _storage.saveUser(updated.encode());
      return updated;
    });
  }

  @override
  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    await _storage.clear();
  }
}
