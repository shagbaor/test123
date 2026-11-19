import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class UnderReviewBanner extends StatelessWidget {
  const UnderReviewBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFFFEBE0),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: context.colors.walletOrangeBg,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                PhosphorIcons.clock(),
                color: context.colors.walletOrange,
                size: 20,
              ),
            ),
          ),
          const Gap(14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Under Review',
                  style: context.semiBold16.copyWith(
                    color: context.colors.vpTextColor,
                    fontSize: 15,
                  ),
                ),
                const Gap(4),
                Text(
                  'Your documents are under review. This usually takes 24-48 hours.',
                  style: context.regular12.copyWith(
                    color: context.colors.vpMuteText,
                    height: 1.35,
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
