// ignore_for_file: lines_longer_than_80_chars

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/base/input_formatters.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_responsive_scroller.dart';
import 'package:vorapicks/core/widget/app_text_field.dart';
import 'package:vorapicks/features/wallet/models/add_money_state.dart';
import 'package:vorapicks/features/wallet/presentation/providers/add_money_notifier.dart';

@RoutePage()
class AddMoneyAmountPage extends ConsumerStatefulWidget {
  const AddMoneyAmountPage({super.key});

  @override
  ConsumerState<AddMoneyAmountPage> createState() => _AddMoneyAmountPageState();
}

class _AddMoneyAmountPageState extends ConsumerState<AddMoneyAmountPage> {
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          // Content
          Expanded(
            child: AppResponsiveScroller(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: context.colors.walletGreenBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: context.colors.walletGreen,
                          width: .8,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            PhosphorIcons.wallet(),
                            color: context.colors.vpTextColor,
                            size: 24,
                          ),
                          const Gap(12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Current Balance',
                                style: context.regular12.copyWith(
                                  color: context.colors.vpMuteText,
                                ),
                              ),
                              const Gap(2),
                              Text(
                                24.50.naira,
                                style: context.semiBold20.copyWith(
                                  color: context.colors.vpTextColor,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Gap(24),
                    Text(
                      'How much do you want to add?',
                      style: context.regular13,
                    ),
                    const Gap(16),
                    Column(
                      children: [
                        Row(
                          children: [
                            for (int i = 0; i < 3; i++) ...[
                              if (i > 0) const Gap(12),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    _amountController.clear();
                                    notifier.selectPresetAmount(
                                      presetAmounts[i],
                                    );
                                  },
                                  child: Container(
                                    height: 46,
                                    decoration: BoxDecoration(
                                      color:
                                          state.selectedAmount ==
                                              presetAmounts[i]
                                          ? context.colors.vpGreen
                                          : context.colors.vpWhite,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: context.colors.vpDivider,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        presetAmounts[i].naira,
                                        style: context.regular13.copyWith(
                                          fontWeight: FontWeight.w500,
                                          color:
                                              state.selectedAmount ==
                                                  presetAmounts[i]
                                              ? Colors.white
                                              : context.colors.vpTextColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const Gap(12),
                        Row(
                          children: [
                            for (int i = 3; i < 6; i++) ...[
                              if (i > 3) const Gap(12),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    _amountController.clear();
                                    notifier.selectPresetAmount(
                                      presetAmounts[i],
                                    );
                                  },
                                  child: Container(
                                    height: 46,
                                    decoration: BoxDecoration(
                                      color:
                                          state.selectedAmount ==
                                              presetAmounts[i]
                                          ? context.colors.vpGreen
                                          : context.colors.vpWhite,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: context.colors.vpDivider,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        presetAmounts[i].naira,
                                        style: context.regular13.copyWith(
                                          fontWeight: FontWeight.w500,
                                          color:
                                              state.selectedAmount ==
                                                  presetAmounts[i]
                                              ? Colors.white
                                              : context.colors.vpTextColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                    const Gap(20),
                    Text(
                      'Or enter custom amount',
                      style: context.regular12.copyWith(
                        color: context.colors.vpMuteText,
                      ),
                    ),
                    const Gap(8),
                    AppTextField(
                      controller: _amountController,
                      hint: 'Enter amount',
                      prefix: Text(
                        '₦',
                        style: context.medium16.copyWith(
                          color: context.colors.vpMuteText,
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        ThousandsSeparatorFormatter(),
                      ],
                      onChanged: (value) {
                        final rawString = value.replaceAll(
                          RegExp(r'[^\d]'),
                          '',
                        );
                        if (rawString.isEmpty) {
                          notifier.setCustomAmount(0);
                        } else {
                          final amount = double.tryParse(rawString);
                          if (amount != null) {
                            notifier.setCustomAmount(amount);
                          }
                        }
                      },
                    ),
                    const Gap(24),
                    if (state.effectiveAmount > 0) ...[
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: context.colors.vpLightGrey,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "You're adding",
                              style: context.regular12.copyWith(
                                color: context.colors.vpMuteText,
                              ),
                            ),
                            const Gap(4),
                            Text(
                              state.effectiveAmount.naira,
                              style: context.semiBold20.copyWith(
                                color: context.colors.vpTextColor,
                              ),
                            ),
                            const Gap(4),
                            Text(
                              'New balance: ${(24.50 + state.effectiveAmount).naira}',
                              style: context.regular12.copyWith(
                                color: context.colors.vpMuteText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Gap(24),
                    ],
                    const Spacer(),
                    // Deposit button
                    AppButton(
                      text: 'Deposit ${state.effectiveAmount.naira}',
                      onPressed: state.effectiveAmount > 0
                          ? () {
                              if (state.selectedPaymentMethod ==
                                  PaymentMethod.bankTransfer) {
                                context.router.push(
                                  const AddMoneyBankTransferRoute(),
                                );
                              } else {
                                context.router.push(
                                  const AddMoneyProcessingRoute(),
                                );
                              }
                            }
                          : null,
                    ),
                    const Gap(20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
