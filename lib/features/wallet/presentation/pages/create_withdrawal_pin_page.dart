import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_responsive_scroller.dart';
import 'package:vorapicks/features/wallet/presentation/providers/create_withdrawal_pin_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/custom_pin_keypad.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/pin_display_boxes.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/security_notice_card.dart';

@RoutePage()
class CreateWithdrawalPinPage extends ConsumerWidget {
  const CreateWithdrawalPinPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(createWithdrawalPinProvider);
    final notifier = ref.read(createWithdrawalPinProvider.notifier);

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
                      const Gap(12),
                      Text(
                        state.isConfirmStep
                            ? 'Confirm Withdrawal PIN'
                            : 'Create Withdrawal PIN',
                        style: context.semiBold24.copyWith(
                          color: context.colors.vpTextColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const Gap(12),
                      Text(
                        state.isConfirmStep
                            ? 'Re-enter your 6-digit PIN to confirm.'
                            : 'Create a 6-digit PIN to secure all\nwithdrawals from your wallet.',
                        style: context.regular14.copyWith(
                          color: context.colors.vpMuteText,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const Gap(24),
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.colors.walletGreenBg,
                        ),
                        child: Center(
                          child: Icon(
                            PhosphorIcons.lockSimple(),
                            color: context.colors.walletGreenDark,
                            size: 32,
                          ),
                        ),
                      ),
                      const Gap(28),
                      PinDisplayBoxes(
                        pin: state.currentPin,
                        obscure: state.isConfirmStep,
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
                        onDigitPressed: notifier.appendDigit,
                        onBackspacePressed: notifier.removeDigit,
                      ),
                      const Gap(20),
                      const SecurityNoticeCard(
                        title: 'Keep your PIN secure',
                        subtitle: 'Do not share your PIN with anyone.',
                      ),
                      const Gap(24),
                      AppButton(
                        text: 'Continue',
                        onPressed: state.currentPin.length == 6
                            ? () {
                                final isSuccess = notifier.proceedNextStep();
                                if (isSuccess) {
                                  context.router.replace(
                                    const EnterWithdrawalPinRoute(),
                                  );
                                }
                              }
                            : null,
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

