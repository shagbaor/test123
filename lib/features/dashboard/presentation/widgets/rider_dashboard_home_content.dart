import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/dashboard/models/rider_job_tab.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/rider_dashboard_notifier.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/rider_dashboard_header.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/rider_delivery_tile.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/rider_job_card.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/rider_job_tabs.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/rider_metrics_summary_card.dart';

class RiderDashboardHomeContent extends ConsumerWidget {
  const RiderDashboardHomeContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(riderDashboardProvider);
    final notifier = ref.read(riderDashboardProvider.notifier);

    final isAvailableTab = state.selectedTab == RiderJobTab.availableJobs;
    final jobs = isAvailableTab ? state.availableJobs : state.myDeliveries;

    return Scaffold(
      backgroundColor: context.colors.vpGrey,
      body: SafeArea(
        top: false,
        child: RefreshIndicator(
          color: context.colors.vpGreen,
          onRefresh: notifier.refresh,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              // Overlapping Header Section
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    children: [
                      Container(
                        color: context.colors.vpPrimary,
                        height: MediaQuery.of(context).padding.top,
                      ),
                      const RiderDashboardHeader(),
                    ],
                  ),
                  const Positioned(
                    left: 0,
                    right: 0,
                    bottom: -45,
                    child: RiderMetricsSummaryCard(),
                  ),
                ],
              ),

              // Spacer for overlapping metrics card
              const Gap(64),

              // Segment Tabs
              const RiderJobTabs(),
              const Gap(12),

              // Jobs List
              if (jobs.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Center(
                    child: Text(
                      isAvailableTab
                          ? 'No available jobs right now.'
                          : 'No active deliveries.',
                      style: context.regular14.copyWith(
                        color: context.colors.vpMuteText,
                      ),
                    ),
                  ),
                )
              else
                for (final job in jobs)
                  if (isAvailableTab)
                    RiderJobCard(jobId: job.id)
                  else
                    RiderDeliveryTile(jobId: job.id),

              const Gap(24),
            ],
          ),
        ),
      ),
    );
  }
}
