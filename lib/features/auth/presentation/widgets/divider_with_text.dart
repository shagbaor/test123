import 'package:flutter/material.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class DividerWithText extends StatelessWidget {
  const DividerWithText({
    required this.text, super.key,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: context.colors.vpDivider,
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            text,
            style: context.regular12.copyWith(
              color: context.colors.vpMuteText,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: context.colors.vpDivider,
            thickness: 1,
          ),
        ),
      ],
    );
  }
}
