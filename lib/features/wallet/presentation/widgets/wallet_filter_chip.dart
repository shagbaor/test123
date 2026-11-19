import 'package:flutter/material.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class WalletFilterChip extends StatelessWidget {
  const WalletFilterChip({
    required this.label,
    required this.isActive,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: isActive ? context.colors.vpWhite : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: context.medium16.copyWith(
            fontSize: 12,
            color: isActive
                ? context.colors.vpTextColor
                : context.colors.vpMuteText,
          ),
        ),
      ),
    );
  }
}
