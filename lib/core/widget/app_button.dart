import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

enum _AppButtonType { primary, secondary, ghost }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    this.text,
    this.child,
    this.icon,
    this.onPressed,
    this.width = double.infinity,
    this.height = 46,
    this.padding,
    this.backgroundColor,
    this.foregroundColor,
    this.borderSide,
    this.borderRadius,
    this.isLoading = false,
    this.disabled = false,
  }) : _type = _AppButtonType.primary;

  const AppButton.secondary({
    super.key,
    this.text,
    this.child,
    this.icon,
    this.onPressed,
    this.width = double.infinity,
    this.height = 46,
    this.padding,
    this.backgroundColor,
    this.foregroundColor,
    this.borderSide,
    this.borderRadius,
    this.isLoading = false,
    this.disabled = false,
  }) : _type = _AppButtonType.secondary;

  const AppButton.ghost({
    super.key,
    this.text,
    this.child,
    this.icon,
    this.onPressed,
    this.width = double.infinity,
    this.height = 46,
    this.padding,
    this.backgroundColor,
    this.foregroundColor,
    this.borderSide,
    this.borderRadius,
    this.isLoading = false,
    this.disabled = false,
  }) : _type = _AppButtonType.ghost;

  final String? text;
  final Widget? child;
  final Widget? icon;
  final VoidCallback? onPressed;
  final double width;
  final double height;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final BorderSide? borderSide;
  final BorderRadius? borderRadius;
  final bool isLoading;
  final bool disabled;

  final _AppButtonType _type;

  @override
  Widget build(BuildContext context) {
    final canPress = onPressed != null && !disabled && !isLoading;
    final primaryColor = backgroundColor ?? context.colors.vpGreen;
    final secondaryForeground = foregroundColor ?? context.colors.vpTextColor;

    var content =
        child ??
        Text(
          text ?? '',
          style: context.semiBold16.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        );

    if (isLoading) {
      content = SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            _type == _AppButtonType.primary
                ? context.colors.vpWhite
                : secondaryForeground,
          ),
        ),
      );
    } else if (icon != null) {
      content = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon!,
          const Gap(10),
          Flexible(child: content),
        ],
      );
    }

    final shape = RoundedRectangleBorder(
      borderRadius: borderRadius ?? BorderRadius.circular(16),
      side: borderSide ?? BorderSide.none,
    );
    final buttonPadding = padding ?? const EdgeInsets.symmetric(horizontal: 24);

    final button = switch (_type) {
      _AppButtonType.primary => ElevatedButton(
        onPressed: canPress ? onPressed : null,
        onLongPress: canPress ? HapticFeedback.selectionClick : null,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: shape,
          backgroundColor: primaryColor,
          foregroundColor: foregroundColor ?? context.colors.vpWhite,
          disabledBackgroundColor: isLoading
              ? primaryColor
              : (backgroundColor ?? context.colors.gray50),
          disabledForegroundColor: isLoading
              ? (foregroundColor ?? context.colors.vpWhite)
              : (foregroundColor ?? context.colors.vpMuteText),
          padding: buttonPadding,
          textStyle: context.semiBold16.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        child: content,
      ),
      _AppButtonType.secondary => OutlinedButton(
        onPressed: canPress ? onPressed : null,
        onLongPress: canPress ? HapticFeedback.selectionClick : null,
        style: OutlinedButton.styleFrom(
          shape: shape,
          side:
              borderSide ??
              BorderSide(color: context.colors.vpGray100, width: .8),
          foregroundColor: secondaryForeground,
          disabledForegroundColor: isLoading
              ? secondaryForeground
              : (foregroundColor?.withValues(alpha: 0.5) ??
                    context.colors.vpMuteText),
          padding: buttonPadding,
          textStyle: context.semiBold16.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          backgroundColor: backgroundColor ?? context.colors.vpWhite,
          disabledBackgroundColor: isLoading
              ? (backgroundColor ?? context.colors.vpWhite)
              : (backgroundColor ?? Colors.transparent),
        ),
        child: content,
      ),
      _AppButtonType.ghost => TextButton(
        onPressed: canPress ? onPressed : null,
        onLongPress: canPress ? HapticFeedback.selectionClick : null,
        style: TextButton.styleFrom(
          foregroundColor: secondaryForeground,
          disabledForegroundColor: isLoading
              ? secondaryForeground
              : (foregroundColor?.withValues(alpha: 0.5) ??
                    context.colors.vpMuteText),
          padding: buttonPadding,
          textStyle: context.semiBold16.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          shape: shape,
        ),
        child: content,
      ),
    };

    return SizedBox(width: width, height: height, child: button);
  }
}
