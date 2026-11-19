import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_bottom_sheet.dart';
import 'package:vorapicks/core/widget/app_button.dart';

class AcceptJobSheet extends StatelessWidget {
  const AcceptJobSheet({
    required this.pickupName,
    required this.onAccept,
    super.key,
  });

  final String pickupName;
  final VoidCallback onAccept;

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          Text(
            'Are you sure?',
            style: context.semiBold20.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: context.colors.vpTextColor,
            ),
          ),
          const Gap(10),

          // Subtitle
          Text(
            'Do you want to accept this delivery for $pickupName?',
            textAlign: TextAlign.center,
            style: context.regular14.copyWith(
              fontSize: 15,
              color: context.colors.vpMuteText,
              height: 1.4,
            ),
          ),
          const Gap(24),

          // Accept Button
          AppButton(
            onPressed: () {
              Navigator.of(context).pop();
              onAccept();
            },
            backgroundColor: context.colors.vpGreen,
            text: 'Accept',
          ),
          const Gap(12),

          // Decline Button
          AppButton.secondary(
            onPressed: () => Navigator.of(context).pop(),
            backgroundColor: context.colors.vpWhite,
            borderSide: BorderSide(color: context.colors.vpRed),
            foregroundColor: context.colors.vpRed,
            text: 'Decline',
          ),
        ],
      ),
    );
  }
}
