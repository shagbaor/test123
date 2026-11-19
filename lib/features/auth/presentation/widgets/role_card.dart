import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';

class RoleCard extends StatelessWidget {
  const RoleCard({
    required this.role, required this.isSelected, required this.onTap, super.key,
  });

  final UserRole role;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colors.vpGreenLight
              : context.colors.vpWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? context.colors.vpGreen
                : context.colors.vpStroke,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected
                    ? context.colors.vpGreen.withAlpha(51)
                    : context.colors.vpLightGrey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  _roleIcon(role),
                  size: 24,
                  color: isSelected
                      ? context.colors.vpGreen
                      : context.colors.vpIconColor,
                ),
              ),
            ),
            const Gap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    role.displayName,
                    style: context.semiBold16.copyWith(
                      color: context.colors.vpTextColor,
                    ),
                  ),
                  const Gap(2),
                  Text(
                    role.description,
                    style: context.regular12.copyWith(
                      color: context.colors.vpMuteText,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: context.colors.vpGreen,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  PhosphorIcons.check(),
                  size: 16,
                  color: Colors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }

  IconData _roleIcon(UserRole role) {
    switch (role) {
      case UserRole.buyer:
        return PhosphorIcons.user();
      case UserRole.seller:
        return PhosphorIcons.storefront();
      case UserRole.rider:
        return PhosphorIcons.motorcycle();
    }
  }
}
