import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/widget/cost_row.dart';
import 'package:vorapicks/features/cart/models/cart_model.dart';
import 'package:vorapicks/features/cart/presentation/providers/split_bill_notifier.dart';

class CostBreakdownCard extends ConsumerWidget {
  const CostBreakdownCard({required this.cart, super.key});

  final Cart cart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final splitState = ref.watch(splitBillProvider);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.vpLightGrey,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.vpStroke),
      ),
      child: Column(
        children: [
          CostRow(
            label: 'Subtotal (${cart.itemCount} items)',
            value: cart.subtotal.formatted,
          ),
          const Gap(12),
          CostRow(
            label: 'Delivery fee',
            value: cart.deliveryFee.formatted,
          ),
          const Gap(12),
          Row(
            children: [
              Text('Service fee', style: context.regular14),
              const Gap(4),
              Icon(
                PhosphorIcons.info(),
                color: context.colors.vpMuteText,
                size: 16,
              ),
              const Spacer(),
              Text(
                cart.serviceFee.formatted,
                style: context.regular13.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          if (splitState.isActive) ...[
            const Gap(8),
            Divider(color: context.colors.vpDivider),
            Row(
              children: [
                Text(
                  'Splitted Bill',
                  style: context.semiBold16.copyWith(
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const Gap(12),
            CostRow(
              label: 'You (Initiator)',
              value: splitState.initiatorAmount.naira,
            ),
            ...splitState.partners.map(
              (p) => Padding(
                padding: const EdgeInsets.only(top: 12),
                child: CostRow(
                  label: p.name,
                  value: p.amount.naira,
                ),
              ),
            ),
          ],
          const Gap(8),
          Divider(color: context.colors.vpDivider),
          const Gap(8),
          Row(
            children: [
              Text(
                'Total Bill',
                style: splitState.isActive
                    ? context.regular14.copyWith(
                        fontWeight: FontWeight.w600,
                      )
                    : context.semiBold16.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
              ),
              const Spacer(),
              Text(
                cart.total.formatted,
                style: splitState.isActive
                    ? context.regular14.copyWith(
                        fontWeight: FontWeight.w600,
                      )
                    : context.semiBold16.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: context.colors.vpGreen,
                      ),
              ),
            ],
          ),
          if (splitState.isActive) ...[
            const Gap(12),
            Row(
              children: [
                Text(
                  'Your Share',
                  style: context.semiBold16.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  splitState.initiatorAmount.naira,
                  style: context.semiBold16.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: context.colors.vpGreen,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
