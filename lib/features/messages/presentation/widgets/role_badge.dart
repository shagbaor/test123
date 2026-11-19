import 'package:flutter/material.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/messages/models/chat_session.dart';

class RoleBadge extends StatelessWidget {
  const RoleBadge({required this.role, super.key});

  final PartnerRole role;

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    switch (role) {
      case PartnerRole.seller:
        bgColor = context.colors.vpGreenLight;
        textColor = context.colors.vpSecondary;
      case PartnerRole.buyer:
        bgColor = context.colors.vpLightGrey;
        textColor = context.colors.vpTextColor.withValues(alpha: 0.7);
      case PartnerRole.driver:
        bgColor = context.colors.iconOrange.withValues(alpha: 0.15);
        textColor = const Color(0xFFEA580C);
      case PartnerRole.admin:
        bgColor = context.colors.vpLightGrey;
        textColor = context.colors.vpTextColor.withValues(alpha: 0.7);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        role.displayName,
        style: context.medium18.copyWith(
          color: textColor,
          fontSize: 10,
        ),
      ),
    );
  }
}
