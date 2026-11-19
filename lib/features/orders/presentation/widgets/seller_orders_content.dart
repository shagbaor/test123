import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/orders/presentation/providers/seller_orders_notifier.dart';
import 'package:vorapicks/features/orders/presentation/widgets/seller_order_card.dart';
import 'package:vorapicks/features/orders/presentation/widgets/seller_order_filter_pill.dart';

class SellerOrdersContent extends ConsumerWidget {
  const SellerOrdersContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(sellerOrdersProvider);
    final notifier = ref.read(sellerOrdersProvider.notifier);
    final orders = state.filteredOrders;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Orders',
                            style: context.semiBold24.copyWith(
                              color: context.colors.vpTextColor,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Gap(2),
                          Text(
                            state.newCount > 0
                                ? '${state.newCount} new request${state.newCount > 1 ? 's' : ''} need your attention'
                                : 'All requests up to date',
                            style: context.regular12.copyWith(
                              color: context.colors.vpMuteText,
                            ),
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          context.router.push(const PersonalRequestsRoute());
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: context.colors.walletOrangeBg,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: context.colors.walletOrange.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                PhosphorIcons.userList(),
                                size: 16,
                                color: context.colors.walletOrange,
                              ),
                              const Gap(6),
                              Text(
                                'Personal Requests',
                                style: context.semiBold16.copyWith(
                                  color: context.colors.walletOrange,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Gap(16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        SellerOrderFilterPill(
                          label: 'New',
                          count: state.newCount,
                          isSelected: state.activeFilter == 'new',
                          onTap: () => notifier.setFilter('new'),
                        ),
                        const Gap(10),
                        SellerOrderFilterPill(
                          label: 'In Progress',
                          count: state.inProgressCount,
                          isSelected: state.activeFilter == 'in_progress',
                          onTap: () => notifier.setFilter('in_progress'),
                        ),
                        const Gap(10),
                        SellerOrderFilterPill(
                          label: 'Ready',
                          count: state.readyCount,
                          isSelected: state.activeFilter == 'ready',
                          onTap: () => notifier.setFilter('ready'),
                        ),
                        const Gap(10),
                        SellerOrderFilterPill(
                          label: 'Completed',
                          count: state.completedCount,
                          isSelected: state.activeFilter == 'completed',
                          onTap: () => notifier.setFilter('completed'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: orders.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            PhosphorIcons.receipt(),
                            size: 48,
                            color: context.colors.vpMuteText,
                          ),
                          const Gap(12),
                          Text(
                            'No orders in this status',
                            style: context.semiBold16.copyWith(
                              color: context.colors.vpTextColor,
                            ),
                          ),
                          const Gap(4),
                          Text(
                            'Orders will appear here as they change status.',
                            style: context.regular12.copyWith(
                              color: context.colors.vpMuteText,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      itemCount: orders.length,
                      separatorBuilder: (_, index) => const Gap(16),
                      itemBuilder: (context, index) {
                        return SellerOrderCard(order: orders[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
