import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class PersonalRequestDetailsCard extends StatelessWidget {
  const PersonalRequestDetailsCard({
    required this.description,
    required this.budget,
    required this.deadline,
    super.key,
  });

  final String description;
  final String budget;
  final String deadline;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.colors.vpStroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Request Details',
            style: context.semiBold16.copyWith(
              color: context.colors.vpTextColor,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Gap(12),
          Text(
            description,
            style: context.regular14.copyWith(
              color: context.colors.vpTextColor.withValues(alpha: 0.85),
              height: 1.45,
            ),
          ),
          const Gap(16),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: context.colors.vpGreenLight.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: context.colors.vpGreenLight,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          PhosphorIcons.currencyDollarSimple(),
                          color: context.colors.vpGreen,
                          size: 18,
                        ),
                      ),
                      const Gap(10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Budget',
                            style: context.regular12.copyWith(
                              color: context.colors.vpMuteText,
                              fontSize: 11,
                            ),
                          ),
                          const Gap(1),
                          Text(
                            budget,
                            style: context.semiBold16.copyWith(
                              color: context.colors.vpTextColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: context.colors.walletOrangeBg.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: context.colors.walletOrangeBg,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          PhosphorIcons.clock(),
                          color: context.colors.walletOrange,
                          size: 18,
                        ),
                      ),
                      const Gap(10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Delivery',
                              style: context.regular12.copyWith(
                                color: context.colors.vpMuteText,
                                fontSize: 11,
                              ),
                            ),
                            const Gap(1),
                            Text(
                              deadline,
                              style: context.semiBold16.copyWith(
                                color: context.colors.vpTextColor,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
