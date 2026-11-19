import 'package:flutter/material.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class CostRow extends StatelessWidget {
  const CostRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isBold = false,
    super.key,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isBold ? context.semiBold16 : context.regular13,
        ),
        Text(
          value,
          style: (isBold ? context.semiBold16 : context.regular13).copyWith(
            color: valueColor,
            fontWeight: .w600,
          ),
        ),
      ],
    );
  }
}
