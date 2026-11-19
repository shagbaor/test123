import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

abstract class AppNotification {
  AppNotification._();

  static void success(String message) {
    showOverlay(
      (context, value) => _AnimatedNotificationEntry(
        value: value,
        child: _NotificationCard(
          color: context.colors.vpSecondary,
          backgroundColor: context.colors.vpGrey,
          icon: PhosphorIcons.checkCircle(),
          message: message,
        ),
      ),
      key: const ValueKey('app-notification'),
      curve: Curves.decelerate,
      duration: const Duration(seconds: 3),
    );
  }

  static void error(String message) {
    showOverlay(
      (context, value) => _AnimatedNotificationEntry(
        value: value,
        child: _NotificationCard(
          color: context.colors.vpRed,
          backgroundColor: context.colors.vpGrey,
          icon: PhosphorIcons.warningCircle(),
          message: message,
        ),
      ),
      key: const ValueKey('app-notification'),
      curve: Curves.decelerate,
      duration: const Duration(seconds: 3),
    );
  }

  static void info(String message) {
    showOverlay(
      (context, value) => _AnimatedNotificationEntry(
        value: value,
        child: _NotificationCard(
          color: context.colors.vpPrimary,
          backgroundColor: context.colors.vpGrey,
          icon: PhosphorIcons.info(),
          message: message,
        ),
      ),
      key: const ValueKey('app-notification'),
      curve: Curves.decelerate,
      duration: const Duration(seconds: 3),
    );
  }
}

class _AnimatedNotificationEntry extends StatelessWidget {
  const _AnimatedNotificationEntry({required this.value, required this.child});

  final double value;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Tween<Offset>(
        begin: const Offset(0, 40),
        end: Offset.zero,
      ).transform(value),
      child: Opacity(
        opacity: Tween<double>(begin: 0, end: 1).transform(value),
        child: SafeArea(
          child: Align(alignment: Alignment.topRight, child: child),
        ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.color,
    required this.backgroundColor,
    required this.icon,
    required this.message,
  });

  final Color color;
  final Color backgroundColor;
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Material(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 420),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: backgroundColor,
            border: Border.all(color: color),
          ),
          child: IntrinsicHeight(
            child: Row(
              children: [
                Icon(icon, color: color),
                const Gap(8),
                Expanded(
                  child: Text(
                    message,
                    style: context.regular12.copyWith(color: color),
                    softWrap: true,
                  ),
                ),
                const Gap(8),
                IconButton(
                  onPressed: () {
                    OverlaySupportEntry.of(context)?.dismiss();
                  },
                  icon: Icon(
                    PhosphorIcons.x(),
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
