import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class CustomPinKeypad extends StatelessWidget {
  const CustomPinKeypad({
    required this.onDigitPressed,
    required this.onBackspacePressed,
    super.key,
  });

  final void Function(String digit) onDigitPressed;
  final VoidCallback onBackspacePressed;

  @override
  Widget build(BuildContext context) {
    const keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', 'backspace'],
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          for (final row in keys)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  for (final key in row)
                    Expanded(
                      child: key.isEmpty
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              child: Material(
                                color: context.colors.vpWhite,
                                borderRadius: BorderRadius.circular(12),
                                child: InkWell(
                                  onTap: () {
                                    if (key == 'backspace') {
                                      onBackspacePressed();
                                    } else {
                                      onDigitPressed(key);
                                    }
                                  },
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    height: 52,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: context.colors.vpDivider,
                                      ),
                                    ),
                                    child: Center(
                                      child: key == 'backspace'
                                          ? Icon(
                                              PhosphorIcons.backspace(),
                                              color: context.colors.vpTextColor,
                                              size: 22,
                                            )
                                          : Text(
                                              key,
                                              style: context.medium20.copyWith(
                                                color: context.colors.vpTextColor,
                                              ),
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

