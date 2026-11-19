import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_bottom_sheet.dart';
import 'package:vorapicks/core/widget/app_button.dart';

class ConfirmDeliverySheet extends StatelessWidget {
  const ConfirmDeliverySheet({
    required this.orderId,
    required this.price,
    required this.onConfirm,
    super.key,
  });

  final String orderId;
  final double price;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: context.colors.vpGreenLight,
              shape: BoxShape.circle,
            ),
            child: Icon(
              PhosphorIcons.handshake(PhosphorIconsStyle.fill),
              color: context.colors.vpGreen,
              size: 32,
            ),
          ),
          const Gap(20),
          Text(
            'Confirm Delivery?',
            style: context.semiBold20.copyWith(
              color: context.colors.vpTextColor,
            ),
          ),
          const Gap(10),
          Text(
            'This will release \$${price.toStringAsFixed(2)} to Green Valley Farm. Only confirm if you\'ve received your goods.',
            textAlign: TextAlign.center,
            style: context.regular14.copyWith(
              color: context.colors.vpMuteText,
              height: 1.5,
            ),
          ),
          const Gap(24),
          AppButton(
            text: 'Yes, I Received My Order',
            onPressed: () {
              Navigator.of(context).pop();
              onConfirm();
            },
          ),
          const Gap(12),
          AppButton(
            text: 'Not Yet',
            backgroundColor: context.colors.vpLightGrey,
            foregroundColor: context.colors.vpTextColor,
            onPressed: () => Navigator.of(context).pop(),
          ),
          const Gap(20),
        ],
      ),
    );
  }
}
