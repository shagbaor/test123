import 'package:flutter/widgets.dart';

class OrderStep {
  const OrderStep({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.stepIndex,
    this.showConfirmButton = false,
    this.icon,
  });

  final String title;
  final String subtitle;
  final String time;
  final int stepIndex;
  final bool showConfirmButton;
  final IconData? icon;
}
