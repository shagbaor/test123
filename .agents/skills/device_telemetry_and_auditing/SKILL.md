---
name: device_telemetry_and_auditing
title: Device Telemetry & Session Auditing
description: How to implement robust device metadata capture for session auditing.
---

# Device Telemetry & Session Auditing

When a project requires robust session management (e.g., tracking active sessions, suspicious login detection, or OAuth audit logs), use this pattern to build a `DeviceInfoService` that captures a consistent `AuthDeviceMetadata` payload.

## Core Dependencies

To implement this skill, ensure the following packages are added to `pubspec.yaml`:
- `device_info_plus`
- `dart_ipify`
- `uuid`
- `dio`

## Architectural Approach

1. **Service Boundary**: Create `lib/core/services/device_info_service.dart`.
2. **Metadata Model**: Define an `AuthDeviceMetadata` class containing:
   - `ipAddress` (String?)
   - `platform` (String?)
   - `deviceInfo` (String?)
   - `location` (String?)
   - `deviceId` (String?)
3. **Persistence**: The unique `deviceId` should be generated via `Uuid().v4()` on first launch and persisted locally using `AppStorageService` so the device retains its identity across restarts.
4. **Data Enrichment**:
   - Use `Ipify.ipv4()` to capture the public IP.
   - Use a free IP geolocator (like `ipapi.co`) via `Dio` to map the IP to a coarse `latitude,longitude` if needed.
   - Use `device_info_plus` to capture the hardware model (`androidInfo.model` or `iosInfo.utsname.machine`).

## Code Structure Example

```dart
Future<AuthDeviceMetadata> getAuthDeviceMetadata() async {
  // 1. Fetch IP
  // 2. Fetch Device ID (persist if missing)
  // 3. Map Platform specific info
  // 4. Optionally fetch coarse location based on IP
  return AuthDeviceMetadata(...);
}
```

## Integration Points

- Inject `DeviceInfoService` into `AuthRepository`.
- Append the metadata payload to login, registration, and token refresh requests.
