import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/rider_dashboard_notifier.dart';

class RiderMetricsSummaryCard extends ConsumerWidget {
  const RiderMetricsSummaryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(riderDashboardProvider);

    final metrics = [
      (
        icon: PhosphorIcons.checkCircle(),
        value: '${state.deliveriesCount}',
        label: 'Deliveries',
      ),
      (
        icon: PhosphorIcons.currencyCircleDollar(),
        value: state.earnings,
        label: 'Earnings',
      ),
      (
        icon: PhosphorIcons.path(),
        value: state.distanceKm,
        label: 'Distance',
      ),
      (
        icon: PhosphorIcons.star(PhosphorIconsStyle.fill),
        value: '${state.rating}',
        label: 'Rating',
      ),
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.colors.vpStroke,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          for (final item in metrics)
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF3F4F6),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        item.icon,
                        color: const Color(0xFF6B7280),
                        size: 20,
                      ),
                    ),
                  ),
                  const Gap(10),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      item.value,
                      style: context.semiBold16.copyWith(
                        color: context.colors.vpTextColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Gap(4),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      item.label,
                      style: context.regular12.copyWith(
                        color: const Color(0xFF9CA3AF),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
