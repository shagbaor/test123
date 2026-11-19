import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/features/cart/presentation/providers/cart_notifier.dart';
import 'package:vorapicks/features/cart/presentation/providers/split_bill_notifier.dart';
import 'package:vorapicks/features/cart/presentation/sheets/split_bill_sheet.dart';

class SplitBillCard extends ConsumerWidget {
  const SplitBillCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartState = ref.watch(cartProvider);
    final cart = cartState.cart;
    if (cart == null) return const SizedBox.shrink();

    final splitState = ref.watch(splitBillProvider);
    final total = cart.total.amount;

    return InkWell(
      onTap: () {
        ref.read(splitBillDraftProvider.notifier).enterSetupMode();
        context.showBottomSheet(
          child: const SplitBillSheet(),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: splitState.isActive
          ? DottedBorder(
              options: RoundedRectDottedBorderOptions(
                radius: const Radius.circular(12),
                color: !splitState.isValid(total)
                    ? Colors.amber.shade700
                    : context.colors.vpGreen,
                strokeWidth: 1.7,
                dashPattern: const [4, 4],
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 18,
                ),
                decoration: BoxDecoration(
                  color: !splitState.isValid(total)
                      ? Colors.amber.shade50.withValues(alpha: 0.8)
                      : context.colors.vpGreenLight.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: !splitState.isValid(total)
                            ? Colors.amber.shade100
                            : context.colors.vpGreenLight,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        PhosphorIcons.user(PhosphorIconsStyle.fill),
                        color: !splitState.isValid(total)
                            ? Colors.amber.shade800
                            : context.colors.vpGreen,
                        size: 16,
                      ),
                    ),
                    const Gap(10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            !splitState.isValid(total)
                                ? 'Cart total updated'
                                : 'Split active: ${splitState.partners.length + 1} people',
                            style: context.semiBold16.copyWith(
                              fontSize: 13,
                              color: !splitState.isValid(total)
                                  ? Colors.amber.shade900
                                  : context.colors.vpGreen,
                            ),
                          ),
                          const Gap(2),
                          Text(
                            !splitState.isValid(total)
                                ? 'Tap edit to adjust split shares'
                                : 'You pay ${splitState.initiatorAmount.naira} others notified',
                            style: context.regular12.copyWith(
                              color: !splitState.isValid(total)
                                  ? Colors.amber.shade800
                                  : context.colors.vpGreen,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: !splitState.isValid(total)
                            ? Colors.amber.shade100
                            : context.colors.vpGreenLight,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        !splitState.isValid(total) ? 'Stale' : 'Active',
                        style: context.semiBold16.copyWith(
                          fontSize: 12,
                          color: !splitState.isValid(total)
                              ? Colors.amber.shade900
                              : context.colors.vpGreen,
                        ),
                      ),
                    ),
                    const Gap(8),
                    Icon(
                      PhosphorIcons.pencilSimpleLine(),
                      color: context.colors.vpMuteText,
                      size: 18,
                    ),
                  ],
                ),
              ),
            )
          : DottedBorder(
              options: RoundedRectDottedBorderOptions(
                radius: const Radius.circular(12),
                color: context.colors.gray50,
                strokeWidth: 1.7,
                dashPattern: const [4, 4],
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 18,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      PhosphorIcons.userCircle(),
                      size: 24,
                    ),
                    const Gap(6),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Split the Bill',
                            style: context.semiBold16.copyWith(
                              fontSize: 13,
                            ),
                          ),
                          const Gap(2),
                          Text(
                            'Share the cost with friends or family',
                            style: context.regular12.copyWith(
                              color: context.colors.vpMuteText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      PhosphorIcons.caretRight(),
                      color: context.colors.vpMuteText,
                      size: 13,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
