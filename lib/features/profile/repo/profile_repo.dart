import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/profile/models/profile_state.dart';
import 'package:vorapicks/features/profile/models/saved_address.dart';

abstract class ProfileRepository {
  Future<ApiResponse<ProfileState>> getProfile(UserRole role);
  Future<ApiResponse<void>> updateProfile({
    required String displayName,
    required String email,
    required String phone,
  });
  Future<ApiResponse<void>> updateSellerBusinessInfo({
    required String businessName,
    required String ownerName,
    required String cacNumber,
    required String taxId,
    required String businessAddress,
    required String businessType,
    required String stateName,
    required String cityArea,
  });

  // Saved Addresses API
  Future<ApiResponse<List<SavedAddress>>> getSavedAddresses();
  Future<ApiResponse<List<SavedAddress>>> addSavedAddress(SavedAddress address);
  Future<ApiResponse<List<SavedAddress>>> updateSavedAddress(SavedAddress address);
  Future<ApiResponse<List<SavedAddress>>> removeSavedAddress(String id);
  Future<ApiResponse<List<SavedAddress>>> setDefaultAddress(String id);
}
