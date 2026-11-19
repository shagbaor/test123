import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/features/auth/models/auth_user.dart';

final userProfileProvider = StateProvider<AuthUser?>((ref) => null);
