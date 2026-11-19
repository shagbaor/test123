import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/rider_dashboard_notifier.dart';

class RiderDashboardHeader extends ConsumerWidget {
  const RiderDashboardHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(riderDashboardProvider);

    return Container(
      color: context.colors.vpPrimary,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 80),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Color(0xFF5850EC),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                PhosphorIcons.user(PhosphorIconsStyle.fill),
                color: const Color(0xFFFFEE2E),
                size: 26,
              ),
            ),
          ),
          const Gap(14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Welcome back,',
                  style: context.regular12.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 13,
                  ),
                ),
                const Gap(2),
                Text(
                  state.riderName,
                  style: context.semiBold20.copyWith(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(4),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFF59E0B),
                      size: 17,
                    ),
                    const Gap(4),
                    Text(
                      '${state.rating} · ${state.totalTrips} trips',
                      style: context.regular14.copyWith(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              PhosphorIcons.bell(),
              color: Colors.white,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
