import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/wallet/models/add_money_state.dart';
import 'package:vorapicks/features/wallet/presentation/providers/add_money_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/payment_method_card.dart';

@RoutePage()
class AddMoneyPage extends ConsumerWidget {
  const AddMoneyPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addMoneyProvider);
    final notifier = ref.read(addMoneyProvider.notifier);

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
                  'Add Money',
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
                  PaymentMethodCard(
                    title: 'Bank Transfer',
                    icon: PhosphorIcons.bank(),
                    isSelected:
                        state.selectedPaymentMethod ==
                        PaymentMethod.bankTransfer,
                    onTap: () => notifier.selectPaymentMethod(
                      PaymentMethod.bankTransfer,
                    ),
                  ),
                  const Gap(12),
                  PaymentMethodCard(
                    title: 'Debit Card',
                    subtitle: 'Visa, Mastercard, Verve',
                    icon: PhosphorIcons.creditCard(),
                    isSelected:
                        state.selectedPaymentMethod == PaymentMethod.debitCard,
                    onTap: () =>
                        notifier.selectPaymentMethod(PaymentMethod.debitCard),
                  ),
                  const Spacer(),
                  AppButton(
                    text: 'Continue',
                    onPressed: state.selectedPaymentMethod != null
                        ? () {
                            context.router.push(const AddMoneyAmountRoute());
                          }
                        : null,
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
