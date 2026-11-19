import 'dart:convert';

import 'package:vorapicks/features/auth/models/user_role.dart';

class AuthUser {
  const AuthUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.requiresProfileCompletion,
    this.role = UserRole.buyer,
    this.availableRoles = const [UserRole.buyer],
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    final roleString = json['role'] as String?;
    final availableRolesList = json['availableRoles'] as List<dynamic>?;

    return AuthUser(
      id: json['id'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String,
      requiresProfileCompletion:
          json['requiresProfileCompletion'] as bool? ?? false,
      role: _parseUserRole(roleString),
      availableRoles: _parseAvailableRoles(availableRolesList),
    );
  }

  static UserRole _parseUserRole(String? value) {
    if (value == null) return UserRole.buyer;
    return UserRole.values.firstWhere(
      (r) => r.name == value,
      orElse: () => UserRole.buyer,
    );
  }

  static List<UserRole> _parseAvailableRoles(List<dynamic>? list) {
    if (list == null || list.isEmpty) return [UserRole.buyer];
    return list
        .map((e) => UserRole.values.firstWhere(
              (r) => r.name == e.toString(),
              orElse: () => UserRole.buyer,
            ))
        .toSet()
        .toList();
  }

  final String id;
  final String email;
  final String displayName;
  final bool requiresProfileCompletion;
  final UserRole role;
  final List<UserRole> availableRoles;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'requiresProfileCompletion': requiresProfileCompletion,
      'role': role.name,
      'availableRoles': availableRoles.map((r) => r.name).toList(),
    };
  }

  String encode() => jsonEncode(toJson());

  AuthUser copyWith({
    String? id,
    String? email,
    String? displayName,
    bool? requiresProfileCompletion,
    UserRole? role,
    List<UserRole>? availableRoles,
  }) {
    return AuthUser(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      requiresProfileCompletion:
          requiresProfileCompletion ?? this.requiresProfileCompletion,
      role: role ?? this.role,
      availableRoles: availableRoles ?? this.availableRoles,
    );
  }
}
