import 'package:vorapicks/features/profile/models/profile_state.dart';

class UserProfileDto {
  const UserProfileDto({
    required this.displayName,
    required this.email,
    required this.phone,
    required this.memberSince, required this.walletBalance, required this.splitRequestsPending, this.avatarUrl,
  });

  factory UserProfileDto.fromJson(Map<String, dynamic> json) {
    return UserProfileDto(
      displayName: json['displayName'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      avatarUrl: json['avatarUrl'] as String?,
      memberSince: json['memberSince'] as String,
      walletBalance: (json['walletBalance'] as num).toDouble(),
      splitRequestsPending: json['splitRequestsPending'] as int,
    );
  }

  final String displayName;
  final String email;
  final String phone;
  final String? avatarUrl;
  final String memberSince;
  final double walletBalance;
  final int splitRequestsPending;

  Map<String, dynamic> toJson() {
    return {
      'displayName': displayName,
      'email': email,
      'phone': phone,
      'avatarUrl': avatarUrl,
      'memberSince': memberSince,
      'walletBalance': walletBalance,
      'splitRequestsPending': splitRequestsPending,
    };
  }

  ProfileState toDomain({required List<ProfileMenuItem> menuItems}) {
    return ProfileState(
      displayName: displayName,
      email: email,
      phone: phone,
      avatarUrl: avatarUrl,
      memberSince: memberSince,
      walletBalance: walletBalance,
      splitRequestsPending: splitRequestsPending,
      menuItems: menuItems,
    );
  }
}
