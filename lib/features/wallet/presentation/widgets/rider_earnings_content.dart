import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/rider_dashboard_notifier.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/rider_delivery_tile.dart';

class RiderEarningsContent extends ConsumerWidget {
  const RiderEarningsContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(riderDashboardProvider);

    final bars = [
      (day: 'Mon', height: 40.0, isSelected: false, value: null),
      (day: 'Tue', height: 55.0, isSelected: false, value: null),
      (day: 'Wed', height: 35.0, isSelected: false, value: null),
      (day: 'Thu', height: 70.0, isSelected: false, value: null),
      (day: 'Fri', height: 48.0, isSelected: false, value: null),
      (day: 'Sat', height: 90.0, isSelected: false, value: null),
      (day: 'Sun', height: 75.0, isSelected: true, value: r'$24'),
    ];

    return Scaffold(
      backgroundColor: context.colors.vpGrey,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            const Gap(8),
            // Header
            Text(
              'My Earnings',
              style: context.semiBold20.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: context.colors.vpTextColor,
              ),
            ),
            const Gap(20),

            // Total Career Earnings Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: context.colors.vpWhite,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: context.colors.vpStroke,
                  width: 1.2,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Career Earnings',
                          style: context.regular14.copyWith(
                            color: const Color(0xFF9CA3AF),
                            fontSize: 14,
                          ),
                        ),
                        const Gap(6),
                        Text(
                          '₦142,000.00',
                          style: context.semiBold20.copyWith(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: context.colors.vpTextColor,
                          ),
                        ),
                        const Gap(6),
                        Text(
                          '312 deliveries completed',
                          style: context.semiBold16.copyWith(
                            fontSize: 14,
                            color: const Color(0xFF28A37B),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF28A37B),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    child: Text(
                      'Withdraw',
                      style: context.semiBold16.copyWith(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Gap(16),

            // This Week Bar Chart Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: context.colors.vpWhite,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: context.colors.vpStroke,
                  width: 1.2,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'This Week',
                        style: context.semiBold16.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: context.colors.vpTextColor,
                        ),
                      ),
                      Text(
                        r'$162.00 total',
                        style: context.semiBold16.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF28A37B),
                        ),
                      ),
                    ],
                  ),
                  const Gap(24),

                  // Bar Chart Graphic
                  SizedBox(
                    height: 120,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        for (final b in bars)
                          Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              if (b.value != null) ...[
                                Text(
                                  b.value!,
                                  style: context.semiBold16.copyWith(
                                    fontSize: 11,
                                    color: const Color(0xFF28A37B),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Gap(4),
                              ] else
                                const SizedBox(height: 18),
                              Container(
                                width: 32,
                                height: b.height,
                                decoration: BoxDecoration(
                                  color: b.isSelected
                                      ? const Color(0xFF0F3D2E)
                                      : const Color(0xFFDCFCE7),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              const Gap(8),
                              Text(
                                b.day,
                                style: context.regular12.copyWith(
                                  fontSize: 12,
                                  fontWeight: b.isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: b.isSelected
                                      ? const Color(0xFF0F3D2E)
                                      : const Color(0xFF9CA3AF),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Gap(24),

            // Transaction History Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                'Transaction History',
                style: context.semiBold16.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: context.colors.vpTextColor,
                ),
              ),
            ),
            const Gap(12),

            // Delivery tiles
            if (state.myDeliveries.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: Text(
                    'No completed transactions yet.',
                    style: context.regular14.copyWith(
                      color: context.colors.vpMuteText,
                    ),
                  ),
                ),
              )
            else
              for (final job in state.myDeliveries)
                RiderDeliveryTile(jobId: job.id),
          ],
        ),
      ),
    );
  }
}
