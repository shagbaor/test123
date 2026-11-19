import 'package:flutter/material.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class SocialAuthButton extends StatelessWidget {
  const SocialAuthButton({
    required this.onPressed, required this.icon, required this.text, super.key,
  });

  final VoidCallback? onPressed;
  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: context.colors.vpLightGrey,
          foregroundColor: context.colors.vpTextColor,
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 12),
            Text(
              text,
              style: context.semiBold16.copyWith(
                color: context.colors.vpTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
