enum RiderCredentialType {
  driversLicense,
  nationalId;

  String get title {
    switch (this) {
      case RiderCredentialType.driversLicense:
        return "Driver's License";
      case RiderCredentialType.nationalId:
        return 'National ID (NIN)';
    }
  }

  String get subtitle {
    switch (this) {
      case RiderCredentialType.driversLicense:
        return 'Required for all riders';
      case RiderCredentialType.nationalId:
        return 'Owner identification';
    }
  }
}
