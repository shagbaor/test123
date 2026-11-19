import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/rider_dashboard_notifier.dart';

class RiderDeliveryTile extends ConsumerWidget {
  const RiderDeliveryTile({
    required this.jobId,
    super.key,
  });

  final String jobId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final job = ref.watch(
      riderDashboardProvider.select(
        (s) => s.myDeliveries.firstWhere(
          (j) => j.id == jobId,
          orElse: () => s.availableJobs.firstWhere(
            (j) => j.id == jobId,
          ),
        ),
      ),
    );

    return GestureDetector(
      onTap: () => context.router.push(TrackOrderRoute(orderid: jobId)),
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: context.colors.vpWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: context.colors.vpStroke,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Icon(
                  PhosphorIcons.moped(),
                  color: const Color(0xFF28A37B),
                  size: 22,
                ),
              ),
            ),
            const Gap(14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    job.dropoffName,
                    style: context.semiBold16.copyWith(
                      fontSize: 15,
                      color: context.colors.vpTextColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Gap(3),
                  Text(
                    '${job.id} · Today, 10:32 AM',
                    style: context.regular12.copyWith(
                      fontSize: 13,
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '+${job.amount}',
                  style: context.semiBold16.copyWith(
                    fontSize: 16,
                    color: context.colors.vpTextColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(3),
                Text(
                  'paid',
                  style: context.regular12.copyWith(
                    fontSize: 12,
                    color: const Color(0xFF28A37B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
