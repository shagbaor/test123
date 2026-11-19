import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/gen/assets.gen.dart';

class PersonalRequestCustomerCard extends StatelessWidget {
  const PersonalRequestCustomerCard({
    required this.customerName,
    required this.phoneNumber,
    super.key,
    this.customerAvatar,
  });

  final String customerName;
  final String phoneNumber;
  final String? customerAvatar;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.colors.vpStroke),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: SizedBox(
              width: 48,
              height: 48,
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
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(3),
                Text(
                  phoneNumber,
                  style: context.regular12.copyWith(
                    color: context.colors.vpMuteText,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: context.colors.vpGreenLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  PhosphorIcons.whatsappLogo(),
                  color: context.colors.vpGreen,
                  size: 20,
                ),
              ),
              const Gap(8),
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: context.colors.walletOrangeBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  PhosphorIcons.phone(),
                  color: context.colors.walletOrange,
                  size: 18,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
