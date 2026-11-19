import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/profile/models/profile_state.dart';
import 'package:vorapicks/features/profile/repo/profile_repo.dart';

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>((
  ref,
) {
  ref.watch(appAuthStateProvider.select((value) => value.status));
  return ProfileNotifier(locator<ProfileRepository>(), ref);
});

class ProfileNotifier extends AuthBoundNotifier<ProfileState> {
  ProfileNotifier(this._repo, Ref ref) : super(ref, const ProfileState()) {
    initialize();
  }

  final ProfileRepository _repo;

  @override
  Future<void> onAuthenticated() async {
    await refresh();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, error: null);
    final role = ref.read(appAuthStateProvider).selectedRole ?? UserRole.buyer;
    final result = await _repo.getProfile(role);
    if (!mounted) return;
    final profile = result.data;
    if (profile != null) {
      state = state.copyWith(
        isLoading: false,
        displayName: profile.displayName,
        email: profile.email,
        phone: profile.phone,
        avatarUrl: profile.avatarUrl,
        memberSince: profile.memberSince,
        walletBalance: profile.walletBalance,
        splitRequestsPending: profile.splitRequestsPending,
        menuItems: profile.menuItems,
      );
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.error?.message,
      );
    }
  }

  Future<bool> updateProfile({
    required String displayName,
    required String email,
    required String phone,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.updateProfile(
      displayName: displayName,
      email: email,
      phone: phone,
    );
    if (!mounted) return false;
    if (result.success) {
      state = state.copyWith(
        isLoading: false,
        displayName: displayName,
        email: email,
        phone: phone,
      );
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.error?.message,
      );
      return false;
    }
  }

  Future<bool> updateSellerBusinessInfo({
    required String businessName,
    required String ownerName,
    required String cacNumber,
    required String taxId,
    required String businessAddress,
    required String businessType,
    required String stateName,
    required String cityArea,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.updateSellerBusinessInfo(
      businessName: businessName,
      ownerName: ownerName,
      cacNumber: cacNumber,
      taxId: taxId,
      businessAddress: businessAddress,
      businessType: businessType,
      stateName: stateName,
      cityArea: cityArea,
    );
    if (!mounted) return false;
    if (result.success) {
      state = state.copyWith(
        isLoading: false,
        businessName: businessName,
        ownerName: ownerName,
        cacNumber: cacNumber,
        taxId: taxId,
        businessAddress: businessAddress,
        businessType: businessType,
        stateName: stateName,
        cityArea: cityArea,
      );
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.error?.message,
      );
      return false;
    }
  }
}
