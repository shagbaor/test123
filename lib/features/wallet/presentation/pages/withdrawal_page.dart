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
import 'package:vorapicks/features/wallet/presentation/providers/wallet_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/providers/withdrawal_notifier.dart';

@RoutePage()
class WithdrawalPage extends ConsumerStatefulWidget {
  const WithdrawalPage({super.key});

  @override
  ConsumerState<WithdrawalPage> createState() => _WithdrawalPageState();
}

class _WithdrawalPageState extends ConsumerState<WithdrawalPage> {
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(withdrawalProvider);
    final balance = ref.watch(walletProvider.select((value) => value.balance));
    final notifier = ref.read(withdrawalProvider.notifier);
    final canContinue =
        state.walletSelected && state.amount >= 200 && state.amount <= balance;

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
                const Gap(16),
                Text(
                  'Withdraw Earnings',
                  style: context.semiBold20.copyWith(
                    color: context.colors.vpTextColor,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: AppResponsiveScroller(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: notifier.selectWallet,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: state.walletSelected
                              ? context.colors.walletGreenBg
                              : context.colors.vpWhite,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: state.walletSelected
                                ? context.colors.walletGreen
                                : context.colors.vpDivider,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              state.walletSelected
                                  ? PhosphorIcons.bank()
                                  : PhosphorIcons.wallet(),
                              color: context.colors.vpTextColor,
                              size: 30,
                            ),
                            const Gap(16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    state.walletSelected
                                        ? 'Zenith Bank'
                                        : 'Vorapicks wallet',
                                    style: context.medium14.copyWith(
                                      color: context.colors.vpTextColor,
                                    ),
                                  ),
                                  Text(
                                    state.walletSelected
                                        ? '2089012345 · Green Valley Farm Ltd'
                                        : 'Balance: ${balance.naira}',
                                    style: context.regular12.copyWith(
                                      color: context.colors.vpMuteText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (!state.walletSelected)
                              Icon(
                                PhosphorIcons.caretRight(),
                                color: context.colors.vpMuteText,
                              ),
                          ],
                        ),
                      ),
                    ),
                    if (state.walletSelected) ...[
                      const Gap(20),
                      Text(
                        'Amount to Withdraw',
                        style: context.medium14.copyWith(
                          color: context.colors.vpTextColor,
                        ),
                      ),
                      const Gap(12),
                      AppTextField(
                        controller: _amountController,
                        hint: 'Enter amount',
                        prefix: Text(
                          '₦',
                          style: context.medium18.copyWith(
                            color: context.colors.vpMuteText,
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [ThousandsSeparatorFormatter()],
                        onChanged: (value) {
                          final raw = value.replaceAll(RegExp(r'[^\d]'), '');
                          notifier.setAmount(double.tryParse(raw) ?? 0);
                        },
                      ),
                      const Gap(16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          for (final amount in const [
                            500.0,
                            1000.0,
                            2000.0,
                            5000.0,
                            10000.0,
                            20000.0,
                          ])
                            SizedBox(
                              width:
                                  (MediaQuery.sizeOf(context).width - 60) / 3,
                              child: AppButton.secondary(
                                text: amount.naira,
                                height: 54,
                                padding: EdgeInsets.zero,
                                onPressed: amount <= balance
                                    ? () {
                                        _amountController.text = amount
                                            .toStringAsFixed(0);
                                        notifier.setAmount(amount);
                                      }
                                    : null,
                              ),
                            ),
                        ],
                      ),
                      const Gap(24),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: context.colors.vpLightGrey,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text('Amount', style: context.regular14),
                                const Spacer(),
                                Text(
                                  state.amount.naira,
                                  style: context.medium14,
                                ),
                              ],
                            ),
                            const Gap(10),
                            Row(
                              children: [
                                Text('Service fee', style: context.regular14),
                                const Spacer(),
                                Text(
                                  state.serviceFee.naira,
                                  style: context.medium14,
                                ),
                              ],
                            ),
                            const Gap(16),
                            Row(
                              children: [
                                Text(
                                  "You'll Receive",
                                  style: context.semiBold16.copyWith(
                                    color: context.colors.vpTextColor,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  state.amountToReceive.naira,
                                  style: context.semiBold16.copyWith(
                                    color: context.colors.walletGreen,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (state.amount > 0 && state.amount < 200)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            'Minimum withdrawal is ₦200.',
                            style: context.regular12.copyWith(
                              color: context.colors.walletRed,
                            ),
                          ),
                        )
                      else if (state.amount > balance)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            'Amount cannot exceed your available balance.',
                            style: context.regular12.copyWith(
                              color: context.colors.walletRed,
                            ),
                          ),
                        ),
                      const Gap(20),
                      const Spacer(),
                        AppButton(
                          text: 'Continue',
                          onPressed: canContinue
                              ? () {
                                  if (state.hasPin) {
                                    context.router.push(
                                      const EnterWithdrawalPinRoute(),
                                    );
                                  } else {
                                    context.router.push(
                                      const CreateWithdrawalPinRoute(),
                                    );
                                  }
                                }
                              : null,
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          const Gap(32),
        ],
      ),
    );
  }
}
