import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/rider_dashboard_notifier.dart';
import 'package:vorapicks/features/dashboard/presentation/sheets/accept_job_sheet.dart';

class RiderJobCard extends ConsumerWidget {
  const RiderJobCard({
    required this.jobId,
    super.key,
  });

  final String jobId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final job = ref.watch(
      riderDashboardProvider.select(
        (s) => s.availableJobs.firstWhere(
          (j) => j.id == jobId,
          orElse: () => s.myDeliveries.firstWhere(
            (j) => j.id == jobId,
          ),
        ),
      ),
    );

    final isAvailable = job.status == 'available';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.colors.vpStroke,
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row: Tag + Payment Protected
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  job.id,
                  style: context.regular12.copyWith(
                    color: const Color(0xFF28A37B),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (job.isPaymentProtected)
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        PhosphorIcons.shieldCheck(PhosphorIconsStyle.fill),
                        color: const Color(0xFF28A37B),
                        size: 16,
                      ),
                      const Gap(4),
                      Flexible(
                        child: Text(
                          'Payment Protected',
                          style: context.regular14.copyWith(
                            color: const Color(0xFF28A37B),
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const Gap(14),

          // Route timeline + Amount Section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Timeline graphic
              Column(
                children: [
                  const Gap(4),
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF97316),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 2,
                    height: 38,
                    color: const Color(0xFFE5E7EB),
                  ),
                ],
              ),
              const Gap(12),

              // Locations Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.pickupName,
                      style: context.semiBold16.copyWith(
                        fontSize: 15,
                        color: context.colors.vpTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      job.pickupAddress,
                      style: context.regular12.copyWith(
                        fontSize: 13,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                    const Gap(16),
                    Text(
                      job.dropoffName,
                      style: context.semiBold16.copyWith(
                        fontSize: 15,
                        color: context.colors.vpTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      job.dropoffAddress,
                      style: context.regular12.copyWith(
                        fontSize: 13,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),

              // Price Block
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    job.amount,
                    style: context.semiBold20.copyWith(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: context.colors.vpTextColor,
                    ),
                  ),
                  const Gap(4),
                  Text(
                    job.bonus,
                    style: context.regular12.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFEA580C),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Gap(18),

          // Action Buttons
          if (isAvailable)
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => ref
                        .read(riderDashboardProvider.notifier)
                        .declineJob(jobId),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFFF383C),
                      side: const BorderSide(
                        color: Color(0xFFFFD1D1),
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(
                      'Decline',
                      style: context.semiBold16.copyWith(
                        fontSize: 15,
                        color: const Color(0xFFFF383C),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      context.showBottomSheet(
                        child: AcceptJobSheet(
                          pickupName: job.pickupName,
                          onAccept: () {
                            ref
                                .read(riderDashboardProvider.notifier)
                                .acceptJob(jobId);
                            context.router
                                .push(TrackOrderRoute(orderid: jobId));
                          },
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF28A37B),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(
                      'Accept',
                      style: context.semiBold16.copyWith(
                        fontSize: 15,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            )
          else
            GestureDetector(
              onTap: () => context.router.push(TrackOrderRoute(orderid: jobId)),
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'Accepted Delivery · Tap to track',
                    style: context.semiBold16.copyWith(
                      fontSize: 14,
                      color: const Color(0xFF28A37B),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
