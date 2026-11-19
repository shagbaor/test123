import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class MetricCard extends StatelessWidget {
  const MetricCard({
    required this.title,
    required this.value,
    super.key,
    this.titleColor,
  });

  final String title;
  final String value;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const .symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: context.colors.vpLightGrey,
        ),
        child: Column(
          children: [
            Text(
              value,
              style: context.semiBold16.copyWith(
                color: titleColor,
              ),
            ),
            const Gap(5),
            Text(
              title,
              style: context.regular12.copyWith(
                color: context.colors.vpMuteText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
