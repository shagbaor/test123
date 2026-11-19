import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class SplitRequestsBanner extends StatelessWidget {
  const SplitRequestsBanner({
    required this.pendingCount,
    this.onTap,
    super.key,
  });

  final int pendingCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    if (pendingCount == 0) return const SizedBox.shrink();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.colors.walletYellowBg.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: context.colors.walletAmber,
            width: 1.3,
          ),
        ),
        child: Row(
          children: [
            // Icon with badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: context.colors.walletAmberBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    PhosphorIcons.squaresFour(),
                    color: context.colors.walletAmber,
                    size: 20,
                  ),
                ),
                Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: context.colors.vpRed,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$pendingCount',
                        style: context.regular12.copyWith(
                          color: context.colors.vpWhite,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Gap(12),
            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$pendingCount Split Requests Pending',
                    style: context.semiBold16.copyWith(
                      color: context.colors.walletBrown,
                      fontSize: 14,
                    ),
                  ),
                  const Gap(4),
                  Text(
                    'Friends are waiting for you to pay your share',
                    style: context.regular12.copyWith(
                      color: context.colors.walletAmber,
                    ),
                  ),
                ],
              ),
            ),
            // Chevron
            Icon(
              PhosphorIcons.caretRight(),
              color: context.colors.walletAmber,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
