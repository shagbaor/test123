import 'package:vorapicks/features/auth/models/rider_credential_type.dart';

class RiderRegistrationState {
  const RiderRegistrationState({
    this.currentStep = 1,
    this.fullName = '',
    this.phoneNumber = '',
    this.ninNumber = '',
    this.state = '',
    this.city = '',
    this.selectedCredentialType,
    this.driversLicensePath,
    this.driversLicenseName,
    this.nationalIdPath,
    this.nationalIdName,
    this.isSubmitting = false,
    this.isSubmitted = false,
    this.error,
  });

  final int currentStep;
  final String fullName;
  final String phoneNumber;
  final String ninNumber;
  final String state;
  final String city;
  final RiderCredentialType? selectedCredentialType;
  final String? driversLicensePath;
  final String? driversLicenseName;
  final String? nationalIdPath;
  final String? nationalIdName;
  final bool isSubmitting;
  final bool isSubmitted;
  final String? error;

  bool get isStep1Valid =>
      fullName.trim().isNotEmpty &&
      phoneNumber.trim().isNotEmpty &&
      ninNumber.trim().isNotEmpty &&
      state.trim().isNotEmpty &&
      city.trim().isNotEmpty;

  bool get isDriversLicenseUploaded => driversLicensePath != null && driversLicensePath!.isNotEmpty;
  bool get isNationalIdUploaded => nationalIdPath != null && nationalIdPath!.isNotEmpty;

  String? documentNameFor(RiderCredentialType type) {
    switch (type) {
      case RiderCredentialType.driversLicense:
        return driversLicenseName;
      case RiderCredentialType.nationalId:
        return nationalIdName;
    }
  }

  bool isDocumentUploaded(RiderCredentialType type) {
    switch (type) {
      case RiderCredentialType.driversLicense:
        return isDriversLicenseUploaded;
      case RiderCredentialType.nationalId:
        return isNationalIdUploaded;
    }
  }

  RiderRegistrationState copyWith({
    int? currentStep,
    String? fullName,
    String? phoneNumber,
    String? ninNumber,
    String? state,
    String? city,
    Object? selectedCredentialType = _sentinel,
    Object? driversLicensePath = _sentinel,
    Object? driversLicenseName = _sentinel,
    Object? nationalIdPath = _sentinel,
    Object? nationalIdName = _sentinel,
    bool? isSubmitting,
    bool? isSubmitted,
    Object? error = _sentinel,
  }) {
    return RiderRegistrationState(
      currentStep: currentStep ?? this.currentStep,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      ninNumber: ninNumber ?? this.ninNumber,
      state: state ?? this.state,
      city: city ?? this.city,
      selectedCredentialType: identical(selectedCredentialType, _sentinel)
          ? this.selectedCredentialType
          : selectedCredentialType as RiderCredentialType?,
      driversLicensePath: identical(driversLicensePath, _sentinel)
          ? this.driversLicensePath
          : driversLicensePath as String?,
      driversLicenseName: identical(driversLicenseName, _sentinel)
          ? this.driversLicenseName
          : driversLicenseName as String?,
      nationalIdPath: identical(nationalIdPath, _sentinel)
          ? this.nationalIdPath
          : nationalIdPath as String?,
      nationalIdName: identical(nationalIdName, _sentinel)
          ? this.nationalIdName
          : nationalIdName as String?,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      error: identical(error, _sentinel) ? this.error : error as String?,
    );
  }
}

const _sentinel = Object();
