import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/checkout/models/payment_method.dart';
import 'package:vorapicks/features/checkout/presentation/providers/checkout_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/payment_method_card.dart';

@RoutePage()
class PaymentMethodPage extends ConsumerStatefulWidget {
  const PaymentMethodPage({super.key});

  @override
  ConsumerState<PaymentMethodPage> createState() => _PaymentMethodPageState();
}

class _PaymentMethodPageState extends ConsumerState<PaymentMethodPage> {
  @override
  void initState() {
    super.initState();
    final state = ref.read(checkoutProvider);
    if (state.paymentMethods.isEmpty) {
      ref.read(checkoutProvider.notifier).loadPaymentMethods();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(checkoutProvider);
    final notifier = ref.read(checkoutProvider.notifier);

    return Scaffold(
      body: Column(
        children: [
          const Gap(55),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Row(
              children: [
                const AppBackButton(),
                const Gap(12),
                Text(
                  'Payment Method',
                  style: context.semiBold20.copyWith(
                    color: context.colors.vpTextColor,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(16),
                  Text(
                    'Choose your payment method',
                    style: context.regular13.copyWith(
                      color: context.colors.vpTextColor,
                    ),
                  ),
                  const Gap(12),
                  if (state.isLoading && state.paymentMethods.isEmpty)
                    const Expanded(
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else ...[
                    ...state.paymentMethods.map((method) {
                      final isSelected = state.selectedPaymentMethodId == method.id;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: PaymentMethodCard(
                          title: method.label,
                          subtitle: method.subtitle,
                          icon: method.type == PaymentMethodType.bankTransfer
                              ? PhosphorIcons.bank()
                              : PhosphorIcons.wallet(),
                          isSelected: isSelected,
                          onTap: () => notifier.selectPaymentMethod(method.id),
                        ),
                      );
                    }),
                    const Gap(16),
                    // Secure Payment Protection card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: context.colors.vpLightGrey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            PhosphorIcons.shield(),
                            color: context.colors.vpGreen,
                          ),
                          const Gap(12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Secure Payment Protection',
                                  style: context.semiBold16.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const Gap(4),
                                Text(
                                  'Your payment will be held securely. '
                                  'Funds are only released to the seller '
                                  'after you confirm successful delivery.',
                                  style: context.regular12.copyWith(
                                    fontSize: 13,
                                    color: context.colors.vpMuteText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const Spacer(),
                  AppButton(
                    text: 'Continue to payment',
                    isLoading: state.isLoading,
                    onPressed: state.selectedPaymentMethodId == null
                        ? null
                        : () async {
                            await notifier.loadOrderSummary();
                            if (context.mounted) {
                              context.router.push(const OrderSummaryRoute());
                            }
                          },
                  ),
                  const Gap(36),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
