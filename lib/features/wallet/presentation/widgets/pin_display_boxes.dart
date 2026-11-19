import 'package:flutter/material.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class PinDisplayBoxes extends StatelessWidget {
  const PinDisplayBoxes({
    required this.pin,
    this.length = 6,
    this.obscure = false,
    super.key,
  });

  final String pin;
  final int length;
  final bool obscure;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (index) {
        final isFilled = index < pin.length;
        final isActive = index == pin.length;
        final char = isFilled ? (obscure ? '•' : pin[index]) : '';

        return Container(
          margin: EdgeInsets.only(right: index == length - 1 ? 0 : 8),
          width: 48,
          height: 58,
          decoration: BoxDecoration(
            color: context.colors.vpWhite,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isActive
                  ? context.colors.walletGreenDark
                  : isFilled
                      ? context.colors.vpTextColor
                      : context.colors.vpDivider,
              width: isActive ? 1.5 : 1,
            ),
          ),
          child: Center(
            child: isActive
                ? Container(
                    width: 2,
                    height: 22,
                    color: context.colors.walletGreenDark,
                  )
                : Text(
                    char,
                    style: context.semiBold20.copyWith(
                      color: context.colors.vpTextColor,
                    ),
                  ),
          ),
        );
      }),
    );
  }
}

