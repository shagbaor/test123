import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class AppIconButton extends StatelessWidget {
  const AppIconButton({
    this.onTap,
    this.icon,
    this.isCircle = false,
    this.backgroundColor,
    super.key,
  });

  final VoidCallback? onTap;
  final IconData? icon;
  final bool? isCircle;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: backgroundColor ?? context.colors.vpLightGrey,
        borderRadius: isCircle! ? null : BorderRadius.circular(12),
        shape: isCircle! ? BoxShape.circle : BoxShape.rectangle,
        boxShadow: [
          BoxShadow(
            color: context.colors.gray50,
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        onPressed: () {
          onTap?.call();
        },
        icon: Icon(icon ?? PhosphorIcons.arrowLeft(), size: 20),
      ),
    );
  }
}
