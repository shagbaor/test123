import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class SellerDashboardHeader extends StatelessWidget {
  const SellerDashboardHeader({
    this.sellerName = 'Green Valley Farm',
    super.key,
  });

  final String sellerName;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            color: Color(0xFF6366F1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            PhosphorIcons.user(),
            color: context.colors.vpWhite,
            size: 24,
          ),
        ),
        const Gap(12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back,',
                style: context.regular12.copyWith(
                  color: context.colors.vpMuteText,
                ),
              ),
              const Gap(2),
              Text(
                sellerName,
                style: context.semiBold16.copyWith(
                  color: context.colors.vpTextColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: context.colors.vpStroke),
          ),
          child: Center(
            child: Icon(
              PhosphorIcons.bell(),
              size: 20,
              color: context.colors.vpTextColor,
            ),
          ),
        ),
      ],
    );
  }
}
