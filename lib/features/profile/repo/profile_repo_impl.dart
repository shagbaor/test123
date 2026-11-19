import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/core/theme/app_colors.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/profile/models/profile_state.dart';
import 'package:vorapicks/features/profile/models/saved_address.dart';
import 'package:vorapicks/features/profile/repo/profile_repo.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl with BaseRepository implements ProfileRepository {
  // In-memory list initialized with the user's mockup addresses
  final List<SavedAddress> _mockAddresses = [
    const SavedAddress(
      id: 'addr_1',
      label: 'Home',
      street: '45 Admiralty Way, Lekki Phase 1',
      cityState: 'Lagos, Lagos State',
      iconType: AddressIconType.home,
      isDefault: true,
    ),
    const SavedAddress(
      id: 'addr_2',
      label: 'Office',
      street: '3rd Floor, Eko Atlantic City Tower B',
      cityState: 'Victoria Island, Lagos, Lagos State',
      iconType: AddressIconType.office,
      isDefault: false,
    ),
    const SavedAddress(
      id: 'addr_3',
      label: 'Mom\'s Place',
      street: '22 Oduduwa Crescent, GRA',
      cityState: 'Ikeja, Lagos, Lagos State',
      iconType: AddressIconType.heart,
      isDefault: false,
    ),
  ];

  @override
  Future<ApiResponse<ProfileState>> getProfile(UserRole role) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 450));
      // Use light theme colors for mock data
      const colors = AppColors.light;
      return ProfileState(
        displayName: 'Adaeze Okonkwo',
        email: 'adaeze.okonkwo@gmail.com',
        phone: '+234 803 456 7890',
        memberSince: 'Member since January 2025',
        walletBalance: 24.50,
        splitRequestsPending: 2,
        menuItems: getProfileMenuItemsForRole(role, colors),
      );
    });
  }

  @override
  Future<ApiResponse<void>> updateProfile({
    required String displayName,
    required String email,
    required String phone,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
  }

  @override
  Future<ApiResponse<void>> updateSellerBusinessInfo({
    required String businessName,
    required String ownerName,
    required String cacNumber,
    required String taxId,
    required String businessAddress,
    required String businessType,
    required String stateName,
    required String cityArea,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 350));
    });
  }

  @override
  Future<ApiResponse<List<SavedAddress>>> getSavedAddresses() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      return List.from(_mockAddresses);
    });
  }

  @override
  Future<ApiResponse<List<SavedAddress>>> addSavedAddress(SavedAddress address) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (address.isDefault) {
        for (var i = 0; i < _mockAddresses.length; i++) {
          _mockAddresses[i] = _mockAddresses[i].copyWith(isDefault: false);
        }
      }
      _mockAddresses.add(address);
      return List.from(_mockAddresses);
    });
  }

  @override
  Future<ApiResponse<List<SavedAddress>>> updateSavedAddress(SavedAddress address) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (address.isDefault) {
        for (var i = 0; i < _mockAddresses.length; i++) {
          _mockAddresses[i] = _mockAddresses[i].copyWith(isDefault: false);
        }
      }
      final index = _mockAddresses.indexWhere((a) => a.id == address.id);
      if (index != -1) {
        _mockAddresses[index] = address;
      }
      return List.from(_mockAddresses);
    });
  }

  @override
  Future<ApiResponse<List<SavedAddress>>> removeSavedAddress(String id) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      _mockAddresses.removeWhere((a) => a.id == id);
      // Ensure we still have a default address if possible
      if (_mockAddresses.isNotEmpty && !_mockAddresses.any((a) => a.isDefault)) {
        _mockAddresses[0] = _mockAddresses[0].copyWith(isDefault: true);
      }
      return List.from(_mockAddresses);
    });
  }

  @override
  Future<ApiResponse<List<SavedAddress>>> setDefaultAddress(String id) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      for (var i = 0; i < _mockAddresses.length; i++) {
        _mockAddresses[i] = _mockAddresses[i].copyWith(
          isDefault: _mockAddresses[i].id == id,
        );
      }
      return List.from(_mockAddresses);
    });
  }
}
