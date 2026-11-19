import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_responsive_scroller.dart';
import 'package:vorapicks/features/wallet/presentation/providers/enter_withdrawal_pin_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/providers/withdrawal_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/custom_pin_keypad.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/pin_display_boxes.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/security_notice_card.dart';

@RoutePage()
class EnterWithdrawalPinPage extends ConsumerWidget {
  const EnterWithdrawalPinPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(enterWithdrawalPinProvider);
    final notifier = ref.read(enterWithdrawalPinProvider.notifier);
    final withdrawalState = ref.watch(withdrawalProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  const AppBackButton(),
                ],
              ),
            ),
            Expanded(
              child: AppResponsiveScroller(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const Gap(16),
                      Text(
                        'Enter PIN to Withdraw',
                        style: context.semiBold24.copyWith(
                          color: context.colors.vpTextColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const Gap(12),
                      Text(
                        'Enter your 6-digit withdrawal PIN\nto continue.',
                        style: context.regular14.copyWith(
                          color: context.colors.vpMuteText,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const Gap(32),
                      PinDisplayBoxes(
                        pin: state.enteredPin,
                        obscure: true,
                      ),
                      const Gap(16),
                      GestureDetector(
                        onTap: () {
                          context.router.push(const CreateWithdrawalPinRoute());
                        },
                        child: Text(
                          'Forgot PIN?',
                          style: context.semiBold14.copyWith(
                            color: context.colors.walletGreenDark,
                          ),
                        ),
                      ),
                      if (state.error != null) ...[
                        const Gap(12),
                        Text(
                          state.error!,
                          style: context.regular12.copyWith(
                            color: context.colors.walletRed,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                      const Gap(32),
                      CustomPinKeypad(
                        onDigitPressed: (digit) {
                          notifier.appendDigit(digit);
                          final nextPin = state.enteredPin + digit;
                          if (nextPin.length == 6) {
                            Future.delayed(const Duration(milliseconds: 150), () {
                              if (notifier.verifyPin()) {
                                context.router.replace(
                                  WithdrawalInitiatedRoute(
                                    amount: withdrawalState.amountToReceive,
                                  ),
                                );
                              }
                            });
                          }
                        },
                        onBackspacePressed: notifier.removeDigit,
                      ),
                      const Gap(24),
                      const SecurityNoticeCard(
                        title: 'Your security matters',
                        subtitle:
                            'Never share your PIN with anyone.\nVorapicks will never ask for it.',
                      ),
                      const Gap(24),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

