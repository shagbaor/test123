import 'dart:developer' as dev;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/services/app_storage_service.dart';
import 'package:vorapicks/core/services/session/session_manager.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/auth/models/app_auth_state.dart';
import 'package:vorapicks/features/auth/models/auth_state.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/user_profile_provider.dart';
import 'package:vorapicks/features/auth/repo/auth_repo.dart';

final appAuthStateProvider = StateProvider<AppAuthState>(
  (ref) => const AppAuthState(),
);

final authNotifier = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    locator<AuthRepository>(),
    locator<AppStorageService>(),
    locator<SessionManager>(),
    ref,
  );
});

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._repo, this._storage, this._sessionManager, this._ref)
    : _lastState = const AuthState(),
      super(const AuthState());

  final AuthRepository _repo;
  final AppStorageService _storage;
  final SessionManager _sessionManager;
  final Ref _ref;
  AuthState _lastState;

  AppAuthState get _authState => _ref.read(appAuthStateProvider);

  Future<void> checkAuthStatus() async {
    final pendingEmail = await _storage.read(key: 'pending_verification_email');
    if (!mounted) return;
    if (pendingEmail != null) {
      _sessionManager.markInvalid();
      _updateAuthState(
        _authState.copyWith(
          status: AAuthState.unverified,
          pendingEmail: pendingEmail,
        ),
      );
      return;
    }

    final token = await _storage.getToken();
    if (!mounted) return;
    if (token == null) {
      _sessionManager.markInvalid();
      _updateAuthState(
        _authState.copyWith(
          status: AAuthState.unauthenticated,
          pendingEmail: null,
        ),
      );
      return;
    }

    _updateState((current) => current.copyWith(isLoading: true, error: null));
    _sessionManager.reset();
    _updateAuthState(_authState.copyWith(status: AAuthState.bootstrapping));

    final result = await _repo.restoreSession();
    if (!mounted) return;
    if (result.success && result.data != null) {
      _sessionManager
        ..reset()
        ..markReady();
      _ref.read(userProfileProvider.notifier).state = result.data;
      final hasCompletedCategory = await _storage.read(key: 'has_completed_buyer_category_selection') == 'true';
      final hasCompletedSellerMerchant = await _storage.read(key: 'has_completed_seller_merchant_selection') == 'true';
      _updateAuthState(
        _authState.copyWith(
          status: result.data!.requiresProfileCompletion
              ? AAuthState.incomplete
              : AAuthState.authenticated,
          pendingEmail: null,
          selectedRole: result.data!.role,
          availableRoles: result.data!.availableRoles,
          hasCompletedBuyerCategorySelection: hasCompletedCategory,
          hasCompletedSellerMerchantSelection: hasCompletedSellerMerchant,
        ),
      );
    } else {
      _sessionManager.markInvalid();
      await signOut();
      if (!mounted) return;
    }

    _updateState((current) => current.copyWith(isLoading: false));
  }

  Future<void> signInDemo({
    required bool requiresProfileCompletion,
    UserRole role = UserRole.buyer,
  }) async {
    _updateState((current) => current.copyWith(isLoading: true, error: null));
    final result = await _repo.signInDemo(
      requiresProfileCompletion: requiresProfileCompletion,
      role: role,
    );
    if (!mounted) return;
    if (result.success && result.data != null) {
      _sessionManager
        ..reset()
        ..markReady();
      _ref.read(userProfileProvider.notifier).state = result.data;
      final hasCompletedCategory = await _storage.read(key: 'has_completed_buyer_category_selection') == 'true';
      final hasCompletedSellerMerchant = await _storage.read(key: 'has_completed_seller_merchant_selection') == 'true';
      _updateAuthState(
        _authState.copyWith(
          status: requiresProfileCompletion
              ? AAuthState.incomplete
              : AAuthState.authenticated,
          pendingEmail: null,
          selectedRole: result.data!.role,
          availableRoles: result.data!.availableRoles,
          hasCompletedBuyerCategorySelection: hasCompletedCategory,
          hasCompletedSellerMerchantSelection: hasCompletedSellerMerchant,
        ),
      );
    } else {
      _updateState((current) => current.copyWith(error: result.error?.message));
    }
    _updateState((current) => current.copyWith(isLoading: false));
  }

  Future<void> selectRole(UserRole role) async {
    final userProfile = _ref.read(userProfileProvider);
    if (userProfile == null) return;
    if (!userProfile.availableRoles.contains(role)) return;

    _ref.read(userProfileProvider.notifier).state = userProfile.copyWith(
      role: role,
    );

    final hasCompletedCategory = await _storage.read(key: 'has_completed_buyer_category_selection') == 'true';
    final hasCompletedSellerMerchant = await _storage.read(key: 'has_completed_seller_merchant_selection') == 'true';

    _updateAuthState(
      _authState.copyWith(
        selectedRole: role,
        status: AAuthState.authenticated,
        hasCompletedBuyerCategorySelection: hasCompletedCategory,
        hasCompletedSellerMerchantSelection: hasCompletedSellerMerchant,
      ),
    );
  }

  Future<void> completeBuyerCategorySelection(String? category) async {
    await _storage.write(
      key: 'has_completed_buyer_category_selection',
      value: 'true',
    );
    if (category != null) {
      await _storage.write(
        key: 'selected_buyer_category',
        value: category,
      );
    }
    _updateAuthState(
      _authState.copyWith(
        hasCompletedBuyerCategorySelection: true,
      ),
    );
  }

  Future<void> completeSellerMerchantSelection(String? merchantType) async {
    await _storage.write(
      key: 'has_completed_seller_merchant_selection',
      value: 'true',
    );
    if (merchantType != null) {
      await _storage.write(
        key: 'selected_seller_merchant_type',
        value: merchantType,
      );
    }
    _updateAuthState(
      _authState.copyWith(
        hasCompletedSellerMerchantSelection: true,
      ),
    );
  }

  Future<void> startEmailVerificationDemo() async {
    await _storage.write(
      key: 'pending_verification_email',
      value: 'verify@samdev.dev',
    );
    if (!mounted) return;
    _sessionManager.markInvalid();
    _updateAuthState(
      _authState.copyWith(
        status: AAuthState.unverified,
        pendingEmail: 'verify@samdev.dev',
      ),
    );
  }

  Future<void> verifyDemoEmail() async {
    _updateState((current) => current.copyWith(isVerifying: true, error: null));
    final result = await _repo.verifyDemoEmail();
    if (!mounted) return;
    if (result.success) {
      _sessionManager.markInvalid();
      _updateAuthState(
        _authState.copyWith(
          status: AAuthState.unauthenticated,
          pendingEmail: null,
        ),
      );
    } else {
      _updateState((current) => current.copyWith(error: result.error?.message));
    }
    _updateState((current) => current.copyWith(isVerifying: false));
  }

  Future<bool> verifyPhoneCode({
    required String phoneNumber,
    required String code,
  }) async {
    _updateState((current) => current.copyWith(isVerifying: true, error: null));
    final result =
        await _repo.verifyPhone(phoneNumber: phoneNumber, code: code);
    if (!mounted) return false;

    if (result.success) {
      final signInResult =
          await _repo.signInDemo(requiresProfileCompletion: false);
      if (!mounted) return false;
      if (signInResult.success && signInResult.data != null) {
        _sessionManager
          ..reset()
          ..markReady();
        _ref.read(userProfileProvider.notifier).state = signInResult.data;
        final hasCompletedCategory = await _storage.read(
              key: 'has_completed_buyer_category_selection',
            ) ==
            'true';
        final hasCompletedSellerMerchant = await _storage.read(
              key: 'has_completed_seller_merchant_selection',
            ) ==
            'true';
        
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            _updateAuthState(
              _authState.copyWith(
                status: AAuthState.authenticated,
                pendingEmail: null,
                selectedRole: signInResult.data!.role,
                availableRoles: signInResult.data!.availableRoles,
                hasCompletedBuyerCategorySelection: hasCompletedCategory,
                hasCompletedSellerMerchantSelection: hasCompletedSellerMerchant,
              ),
            );
          }
        });

        _updateState((current) => current.copyWith(isVerifying: false));
        AppNotification.success('Verification successful!');
        return true;
      } else {
        final errorMsg = signInResult.error?.message ?? 'Failed to sign in.';
        _updateState(
          (current) => current.copyWith(
            isVerifying: false,
            error: errorMsg,
          ),
        );
        AppNotification.error(errorMsg);
        return false;
      }
    } else {
      final errorMsg = result.error?.message ??
          'Invalid verification code. Try "2595".';
      _updateState(
        (current) => current.copyWith(
          isVerifying: false,
          error: errorMsg,
        ),
      );
      AppNotification.error(errorMsg);
      return false;
    }
  }

  Future<bool> resendPhoneCode({
    required String phoneNumber,
  }) async {
    _updateState((current) => current.copyWith(isLoading: true, error: null));
    final result = await _repo.resendPhoneCode(phoneNumber: phoneNumber);
    if (!mounted) return false;
    _updateState((current) => current.copyWith(isLoading: false));
    if (result.success) {
      AppNotification.info('OTP code resent successfully.');
      return true;
    } else {
      final errorMsg = result.error?.message ?? 'Failed to resend code.';
      _updateState((current) => current.copyWith(error: errorMsg));
      AppNotification.error(errorMsg);
      return false;
    }
  }

  Future<void> completeProfile() async {
    _updateState((current) => current.copyWith(isLoading: true, error: null));
    final result = await _repo.completeProfile();
    if (!mounted) return;
    if (result.success && result.data != null) {
      _ref.read(userProfileProvider.notifier).state = result.data;
      final hasCompletedCategory = await _storage.read(key: 'has_completed_buyer_category_selection') == 'true';
      final hasCompletedSellerMerchant = await _storage.read(key: 'has_completed_seller_merchant_selection') == 'true';
      _updateAuthState(
        _authState.copyWith(
          status: AAuthState.authenticated,
          pendingEmail: null,
          selectedRole: result.data!.role,
          availableRoles: result.data!.availableRoles,
          hasCompletedBuyerCategorySelection: hasCompletedCategory,
          hasCompletedSellerMerchantSelection: hasCompletedSellerMerchant,
        ),
      );
    } else {
      _updateState((current) => current.copyWith(error: result.error?.message));
    }
    _updateState((current) => current.copyWith(isLoading: false));
  }

  Future<void> signOut() async {
    try {
      await _repo.signOut();
    } on Object catch (error, stackTrace) {
      dev.log(
        'Sign out failed',
        error: error,
        stackTrace: stackTrace,
        name: 'AuthNotifier',
      );
    }
    if (!mounted) return;

    _sessionManager.markInvalid();
    _ref.read(userProfileProvider.notifier).state = null;
    _updateAuthState(
      const AppAuthState(
        status: AAuthState.unauthenticated,
      ),
    );
  }

  void setSplashAnimationCompleted() {
    _updateAuthState(_authState.copyWith(isSplashAnimationCompleted: true));
  }

  bool _updateState(AuthState Function(AuthState current) update) {
    if (!mounted) return false;
    final nextState = update(_lastState);
    _lastState = nextState;
    state = nextState;
    return true;
  }

  void _updateAuthState(AppAuthState newState) {
    if (!mounted) return;
    _ref.read(appAuthStateProvider.notifier).state = newState;
  }
}
