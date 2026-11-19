import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class SettingsCardContainer extends StatelessWidget {
  const SettingsCardContainer({
    required this.title,
    required this.children,
    super.key,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.colors.vpDivider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.semiBold16.copyWith(
              color: context.colors.vpTextColor,
            ),
          ),
          const Gap(16),
          ...children,
        ],
      ),
    );
  }
}

