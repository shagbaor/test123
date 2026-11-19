import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/features/auth/models/rider_credential_type.dart';
import 'package:vorapicks/features/auth/models/rider_registration_state.dart';

final AutoDisposeStateNotifierProvider<
  RiderRegistrationNotifier,
  RiderRegistrationState
> riderRegistrationProvider = StateNotifierProvider.autoDispose<
  RiderRegistrationNotifier,
  RiderRegistrationState
>((ref) {
  return RiderRegistrationNotifier();
});

class RiderRegistrationNotifier extends StateNotifier<RiderRegistrationState> {
  RiderRegistrationNotifier() : super(const RiderRegistrationState());

  void nextStep() {
    if (state.currentStep < 4) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void previousStep() {
    if (state.currentStep > 1) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void goToStep(int step) {
    if (step >= 1 && step <= 4) {
      state = state.copyWith(currentStep: step);
    }
  }

  void updatePersonalDetails({
    String? fullName,
    String? phoneNumber,
    String? ninNumber,
    String? stateName,
    String? city,
  }) {
    state = state.copyWith(
      fullName: fullName ?? state.fullName,
      phoneNumber: phoneNumber ?? state.phoneNumber,
      ninNumber: ninNumber ?? state.ninNumber,
      state: stateName ?? state.state,
      city: city ?? state.city,
    );
  }

  void selectCredential(RiderCredentialType type) {
    state = state.copyWith(
      selectedCredentialType: type,
      currentStep: 3,
    );
  }

  void uploadDocument({
    required RiderCredentialType type,
    required String fileName,
    required String filePath,
  }) {
    if (type == RiderCredentialType.driversLicense) {
      state = state.copyWith(
        driversLicenseName: fileName,
        driversLicensePath: filePath,
      );
    } else {
      state = state.copyWith(
        nationalIdName: fileName,
        nationalIdPath: filePath,
      );
    }
  }

  void removeDocument(RiderCredentialType type) {
    if (type == RiderCredentialType.driversLicense) {
      state = state.copyWith(
        driversLicenseName: null,
        driversLicensePath: null,
      );
    } else {
      state = state.copyWith(
        nationalIdName: null,
        nationalIdPath: null,
      );
    }
  }

  Future<bool> submitApplication() async {
    state = state.copyWith(isSubmitting: true, error: null);
    await Future.delayed(const Duration(seconds: 1));
    state = state.copyWith(isSubmitting: false, isSubmitted: true);
    return true;
  }
}
