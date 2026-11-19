import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/cart/models/split_bill_state.dart';
import 'package:vorapicks/features/cart/presentation/providers/split_bill_notifier.dart';

class SplitTabSelector extends ConsumerWidget {
  const SplitTabSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final method = ref.watch(splitBillDraftProvider.select((s) => s.method));
    final notifier = ref.read(splitBillDraftProvider.notifier);

    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => notifier.setMethod(SplitMethod.equal),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: method == SplitMethod.equal
                    ? context.colors.vpGreenLight
                    : null,
                border: Border.all(
                  color: method == SplitMethod.equal
                      ? context.colors.vpGreen
                      : context.colors.vpStroke,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  'Equal Split',
                  style: context.semiBold16.copyWith(
                    fontSize: 13,
                    color: method == SplitMethod.equal
                        ? context.colors.vpTextColor
                        : context.colors.vpMuteText,
                  ),
                ),
              ),
            ),
          ),
        ),
        const Gap(8),
        Expanded(
          child: GestureDetector(
            onTap: () => notifier.setMethod(SplitMethod.custom),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: method == SplitMethod.custom
                    ? context.colors.vpGreenLight
                    : null,
                border: Border.all(
                  color: method == SplitMethod.custom
                      ? context.colors.vpGreen
                      : context.colors.vpStroke,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  'Custom Split',
                  style: context.semiBold16.copyWith(
                    fontSize: 13,
                    color: method == SplitMethod.custom
                        ? context.colors.vpTextColor
                        : context.colors.vpMuteText,
                  ),
                ),
              ),
            ),
          ),
        ),
        const Gap(8),
        Expanded(
          child: GestureDetector(
            onTap: () => notifier.setMethod(SplitMethod.percent),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: method == SplitMethod.percent
                    ? context.colors.vpGreenLight
                    : null,
                border: Border.all(
                  color: method == SplitMethod.percent
                      ? context.colors.vpGreen
                      : context.colors.vpStroke,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  'By % Share',
                  style: context.semiBold16.copyWith(
                    fontSize: 13,
                    color: method == SplitMethod.percent
                        ? context.colors.vpTextColor
                        : context.colors.vpMuteText,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
