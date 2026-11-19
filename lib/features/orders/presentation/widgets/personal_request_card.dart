import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/gen/assets.gen.dart';

class PersonalRequestCard extends StatelessWidget {
  const PersonalRequestCard({
    required this.customerName,
    required this.timeAgo,
    required this.status,
    required this.description,
    required this.budget,
    required this.deadline,
    required this.onTap,
    super.key,
    this.customerAvatar,
    this.suggestionsCount = 0,
  });

  final String customerName;
  final String timeAgo;
  final String status;
  final String description;
  final String budget;
  final String deadline;
  final VoidCallback onTap;
  final String? customerAvatar;
  final int suggestionsCount;

  @override
  Widget build(BuildContext context) {
    final statusLower = status.toLowerCase();
    Color statusBg;
    Color statusText;

    if (statusLower.contains('approved')) {
      statusBg = context.colors.vpGreenLight;
      statusText = context.colors.vpGreen;
    } else if (statusLower.contains('sent')) {
      statusBg = context.colors.walletYellowBg;
      statusText = context.colors.walletBrown;
    } else {
      statusBg = context.colors.walletOrangeBg;
      statusText = context.colors.walletOrange;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.colors.vpWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: context.colors.vpStroke),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: SizedBox(
                    width: 44,
                    height: 44,
                    child: Image.asset(
                      customerAvatar ?? Assets.images.avatar.path,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => ColoredBox(
                        color: context.colors.vpInputBg,
                        child: Icon(
                          PhosphorIcons.user(),
                          color: context.colors.vpIconColor,
                        ),
                      ),
                    ),
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        customerName,
                        style: context.semiBold16.copyWith(
                          color: context.colors.vpTextColor,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Gap(2),
                      Text(
                        timeAgo,
                        style: context.regular12.copyWith(
                          color: context.colors.vpMuteText,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusBg,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    status,
                    style: context.semiBold16.copyWith(
                      color: statusText,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const Gap(14),
            Text(
              description,
              style: context.regular14.copyWith(
                color: context.colors.vpTextColor.withValues(alpha: 0.85),
                height: 1.4,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const Gap(14),
            Row(
              children: [
                Row(
                  children: [
                    Icon(
                      PhosphorIcons.currencyDollarSimple(),
                      size: 16,
                      color: context.colors.vpGreen,
                    ),
                    const Gap(4),
                    Text(
                      'Budget: $budget',
                      style: context.semiBold16.copyWith(
                        color: context.colors.vpTextColor,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Gap(16),
                Row(
                  children: [
                    Icon(
                      PhosphorIcons.clock(),
                      size: 16,
                      color: context.colors.walletOrange,
                    ),
                    const Gap(4),
                    Text(
                      deadline,
                      style: context.regular12.copyWith(
                        color: context.colors.vpMuteText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (suggestionsCount > 0) ...[
              const Gap(12),
              Row(
                children: [
                  Icon(
                    PhosphorIcons.listBullets(),
                    size: 16,
                    color: context.colors.vpGreen,
                  ),
                  const Gap(6),
                  Text(
                    '$suggestionsCount suggestions added',
                    style: context.semiBold16.copyWith(
                      color: context.colors.vpGreen,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
