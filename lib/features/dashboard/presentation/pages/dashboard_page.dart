import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/current_role_provider.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/buyer_dashboard_home_content.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/rider_dashboard_home_content.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/seller_dashboard_home_content.dart';

@RoutePage()
class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(currentRoleProvider);

    switch (role) {
      case UserRole.buyer:
        return const BuyerDashboardHomeContent();
      case UserRole.seller:
        return const SellerDashboardHomeContent();
      case UserRole.rider:
        return const RiderDashboardHomeContent();
    }
  }
}
