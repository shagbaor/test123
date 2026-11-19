import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_bottom_sheet.dart';
import 'package:vorapicks/core/widget/app_button.dart';

class DeleteProductSheet extends StatelessWidget {
  const DeleteProductSheet({
    required this.productTitle,
    required this.onConfirmDelete,
    super.key,
  });

  final String productTitle;
  final VoidCallback onConfirmDelete;

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: context.colors.vpRed.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              PhosphorIcons.trash(),
              color: context.colors.vpRed,
              size: 28,
            ),
          ),
          const Gap(16),
          Text(
            'Delete Product?',
            style: context.semiBold24.copyWith(
              color: context.colors.vpTextColor,
              fontSize: 20,
            ),
          ),
          const Gap(8),
          Text(
            'Are you sure you want to delete "$productTitle"? This action cannot be undone.',
            style: context.regular14.copyWith(
              color: context.colors.vpMuteText,
            ),
            textAlign: TextAlign.center,
          ),
          const Gap(28),
          AppButton(
            onPressed: () {
              Navigator.of(context).pop();
              onConfirmDelete();
            },
            backgroundColor: context.colors.vpRed,
            text: 'Yes, Delete Product',
          ),
          const Gap(12),
          AppButton.secondary(
            onPressed: () => Navigator.of(context).pop(),
            backgroundColor: context.colors.vpWhite,
            foregroundColor: context.colors.vpTextColor,
            text: 'Cancel',
          ),
        ],
      ),
    );
  }
}
