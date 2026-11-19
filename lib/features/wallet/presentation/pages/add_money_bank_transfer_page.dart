import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/wallet/models/add_money_state.dart';
import 'package:vorapicks/features/wallet/presentation/providers/add_money_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/bank_detail_row.dart';

@RoutePage()
class AddMoneyBankTransferPage extends ConsumerWidget {
  const AddMoneyBankTransferPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addMoneyProvider);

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
                  'Bank Transfer',
                  style: context.semiBold20.copyWith(
                    color: context.colors.vpTextColor,
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Amount banner
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: context.colors.walletGreen,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Transfer exactly',
                            style: context.regular14.copyWith(
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                          const Gap(8),
                          Text(
                            state.effectiveAmount.naira,
                            style: context.semiBold32.copyWith(
                              color: Colors.white,
                              fontSize: 36,
                            ),
                          ),
                          const Gap(8),
                          Text(
                            'Any other amount will delay processing',
                            style: context.regular14.copyWith(
                              color: Colors.white.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Gap(24),
                  // Bank selection
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'Select Receiving Bank',
                      style: context.medium16.copyWith(
                        color: context.colors.vpMuteText,
                      ),
                    ),
                  ),
                  const Gap(12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: bankOptions.map((bank) {
                        final isSelected = state.selectedBank?.id == bank.id;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => ref
                                .read(addMoneyProvider.notifier)
                                .selectBank(bank),
                            child: Container(
                              margin: EdgeInsets.only(
                                right: bank != bankOptions.last ? 12 : 0,
                              ),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: context.colors.vpWhite,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected
                                      ? context.colors.walletGreen
                                      : context.colors.vpDivider,
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: bank.iconBackgroundColor,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Icon(
                                      bank.icon,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                  const Gap(8),
                                  Text(
                                    bank.name,
                                    style: context.medium16.copyWith(
                                      color: context.colors.vpTextColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const Gap(24),
                  // Account details card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: context.colors.vpLightGrey,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          BankDetailRow(
                            label: 'Bank Name',
                            value: state.selectedBank?.name ?? 'GTBank',
                            onCopy: () {
                              Clipboard.setData(
                                ClipboardData(
                                  text: state.selectedBank?.name ?? 'GTBank',
                                ),
                              );
                            },
                          ),
                          Divider(color: context.colors.vpDivider),
                          BankDetailRow(
                            label: 'Account Number',
                            value: '0123456789',
                            onCopy: () {
                              Clipboard.setData(
                                const ClipboardData(text: '0123456789'),
                              );
                            },
                          ),
                          Divider(color: context.colors.vpDivider),
                          BankDetailRow(
                            label: 'Account Name',
                            value: 'VORAPICKS ESCROW LTD',
                            onCopy: () {
                              Clipboard.setData(
                                const ClipboardData(
                                  text: 'VORAPICKS ESCROW LTD',
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Gap(32),
                  // CTA button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: AppButton(
                      text: "I've Made the Transfer",
                      onPressed: () {
                        context.router.push(
                          const AddMoneyProcessingRoute(),
                        );
                      },
                    ),
                  ),
                  const Gap(20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
