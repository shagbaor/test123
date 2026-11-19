import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/dashboard/models/rider_job_tab.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/rider_dashboard_notifier.dart';

class RiderJobTabs extends ConsumerWidget {
  const RiderJobTabs({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(riderDashboardProvider);
    final notifier = ref.read(riderDashboardProvider.notifier);

    final isAvailableSelected = state.selectedTab == RiderJobTab.availableJobs;
    final isDeliveriesSelected = state.selectedTab == RiderJobTab.myDeliveries;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => notifier.selectTab(RiderJobTab.availableJobs),
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isAvailableSelected
                      ? const Color(0xFF28A37B)
                      : const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Available Jobs',
                      style: context.semiBold16.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isAvailableSelected
                            ? Colors.white
                            : const Color(0xFF6B7280),
                      ),
                    ),
                    const Gap(8),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: isAvailableSelected
                            ? Colors.white.withValues(alpha: 0.25)
                            : const Color(0xFF28A37B),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${state.availableJobs.length}',
                        style: context.regular12.copyWith(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Gap(12),
          Expanded(
            child: GestureDetector(
              onTap: () => notifier.selectTab(RiderJobTab.myDeliveries),
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isDeliveriesSelected
                      ? const Color(0xFF28A37B)
                      : const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'My Deliveries',
                      style: context.semiBold16.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isDeliveriesSelected
                            ? Colors.white
                            : const Color(0xFF6B7280),
                      ),
                    ),
                    const Gap(8),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: isDeliveriesSelected
                            ? Colors.white.withValues(alpha: 0.25)
                            : const Color(0xFF28A37B),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${state.myDeliveries.length}',
                        style: context.regular12.copyWith(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
