import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/cart/models/split_bill_state.dart';
import 'package:vorapicks/features/cart/presentation/providers/cart_notifier.dart';
import 'package:vorapicks/features/cart/presentation/providers/split_bill_notifier.dart';
import 'package:vorapicks/features/cart/presentation/widgets/split_summary_row.dart';

class SplitSummaryView extends ConsumerWidget {
  const SplitSummaryView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartState = ref.watch(cartProvider);
    final cart = cartState.cart;
    if (cart == null) return const SizedBox.shrink();

    final state = ref.watch(splitBillDraftProvider);
    final notifier = ref.read(splitBillDraftProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Gap(10),
        Container(
          decoration: BoxDecoration(
            color: context.colors.vpLightGrey,
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'Split Summary',
                style: context.regular14.copyWith(
                  fontSize: 13,
                  fontWeight: .w700,
                ),
              ),
              const Gap(12),
              Divider(
                height: 1,
                thickness: 1,
                color: context.colors.gray50,
              ),
              SplitSummaryRow(
                isInitiator: true,
                name: 'You',
                email: 'Paying now',
                amount: state.initiatorAmount,
              ),
              ...List.generate(state.partners.length, (index) {
                final partner = state.partners[index];
                final colorIndex = index % SplitBillState.avatarBgColors.length;
                return Column(
                  children: [
                    SplitSummaryRow(
                      isInitiator: false,
                      name: partner.name,
                      email: partner.email,
                      amount: partner.amount,
                      statusText: 'Request pending',
                      bgColor: SplitBillState.avatarBgColors[colorIndex],
                      textColor: SplitBillState.avatarTextColors[colorIndex],
                    ),
                  ],
                );
              }),
              Divider(
                height: 1,
                thickness: 1,
                color: context.colors.gray50,
              ),
              const Gap(16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Bill',
                    style: context.semiBold16.copyWith(fontSize: 13),
                  ),
                  Text(
                    cart.total.formatted,
                    style: context.semiBold16.copyWith(fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Gap(16),

        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.amber.shade50.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                PhosphorIcons.lightbulb(PhosphorIconsStyle.fill),
                color: Colors.amber.shade800,
                size: 20,
              ),
              const Gap(10),
              Expanded(
                child: Text(
                  'Payment requests will be sent to your split partners. The order will be placed once you pay your share — others can pay their portion anytime.',
                  style: context.regular12.copyWith(
                    color: Colors.amber.shade900,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Gap(24),

        // Main CTA
        AppButton(
          text: 'Send Requests & Pay My Share ${state.initiatorAmount.naira}',
          isLoading: state.isSubmitting,
          onPressed: () async {
            final success = await notifier.submitSplitRequests();
            if (success && context.mounted) {
              Navigator.of(context).pop();
            }
          },
        ),
      ],
    );
  }
}
