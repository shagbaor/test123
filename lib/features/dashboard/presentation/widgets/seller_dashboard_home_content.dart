import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/catalog/presentation/sheets/add_product_sheet.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/seller_dashboard_header.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/seller_earnings_card.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/seller_overview_grid.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/seller_quick_actions.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/seller_verification_banner.dart';

class SellerDashboardHomeContent extends ConsumerWidget {
  const SellerDashboardHomeContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SellerDashboardHeader(),
              const Gap(20),
              SellerEarningsCard(
                onWithdraw: () {
                  context.router.push(const WalletRoute());
                },
                onViewHistory: () {
                  context.router.push(const WalletRoute());
                },
              ),
              const Gap(16),
              SellerVerificationBanner(
                onTap: () {
                  context.router.push(const RiderRegistrationRoute());
                },
              ),
              const Gap(24),
              SellerQuickActions(
                onAddProduct: () {
                  context.showBottomSheet(child: const AddProductSheet());
                },
                onAllOrders: () {
                  context.router.push(const OrderRoute());
                },
                onRequests: () {
                  context.router.push(const ActivityFeedRoute());
                },
                onAlerts: () {
                  context.router.push(const ActivityFeedRoute());
                },
              ),
              const Gap(24),
              const SellerOverviewGrid(),
              const Gap(24),
            ],
          ),
        ),
      ),
    );
  }
}
