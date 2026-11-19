import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_responsive_scroller.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/confetti_dot.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/withdrawal_detail_row.dart';

@RoutePage()
class WithdrawalInitiatedPage extends StatelessWidget {
  const WithdrawalInitiatedPage({
    required this.amount,
    super.key,
  });

  final double amount;

  @override
  Widget build(BuildContext context) {
    final displayAmount = amount > 0 ? amount : 100000.0;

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
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: context.colors.walletGreenBg,
                            ),
                          ),
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: context.colors.walletGreenDark,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                          ),
                          // Decorative confetti dots
                          Positioned(
                            top: 8,
                            left: 16,
                            child: ConfettiDot(
                              color: context.colors.walletGreen,
                              size: 6,
                            ),
                          ),
                          Positioned(
                            top: 14,
                            right: 24,
                            child: const ConfettiDot(
                              color: Colors.purpleAccent,
                              size: 8,
                            ),
                          ),
                          Positioned(
                            bottom: 12,
                            left: 24,
                            child: const ConfettiDot(
                              color: Colors.amber,
                              size: 6,
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            right: 18,
                            child: ConfettiDot(
                              color: context.colors.walletTeal,
                              size: 6,
                            ),
                          ),
                        ],
                      ),
                      const Gap(24),
                      Text(
                        'Withdrawal Processed!',
                        style: context.semiBold24.copyWith(
                          color: context.colors.vpTextColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const Gap(10),
                      Text(
                        'Your withdrawal has been\nsuccessfully processed.',
                        style: context.regular14.copyWith(
                          color: context.colors.vpMuteText,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const Gap(28),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: context.colors.vpWhite,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: context.colors.vpDivider,
                          ),
                        ),
                        child: Column(
                          children: [
                            WithdrawalDetailRow(
                              icon: PhosphorIcons.wallet(),
                              label: 'Amount',
                              value: displayAmount.naira,
                            ),
                            const Divider(height: 24),
                            WithdrawalDetailRow(
                              icon: PhosphorIcons.bank(),
                              label: 'Bank',
                              value: 'Zenith Bank',
                            ),
                            const Divider(height: 24),
                            WithdrawalDetailRow(
                              icon: PhosphorIcons.creditCard(),
                              label: 'Account Number',
                              value: '292-001-222-09',
                            ),
                            const Divider(height: 24),
                            WithdrawalDetailRow(
                              icon: PhosphorIcons.calendarBlank(),
                              label: 'Date & Time',
                              value: 'May 27, 2024  •  9:41 AM',
                            ),
                            const Divider(height: 24),
                            WithdrawalDetailRow(
                              icon: PhosphorIcons.hash(),
                              label: 'Reference ID',
                              value: 'VPW-240527-8392',
                            ),
                          ],
                        ),
                      ),
                      const Gap(20),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: context.colors.walletGreenBg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: context.colors.walletGreen.withValues(alpha: 0.15),
                              ),
                              child: Icon(
                                PhosphorIcons.clock(),
                                color: context.colors.walletGreenDark,
                                size: 20,
                              ),
                            ),
                            const Gap(12),
                            Expanded(
                              child: Text(
                                'The funds will be credited to your account within 5–30 minutes.',
                                style: context.regular12.copyWith(
                                  color: context.colors.vpTextColor,
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Gap(32),
                      AppButton(
                        text: 'View Summary',
                        onPressed: () {
                          context.router.replaceAll([const HomeShellRoute()]);
                        },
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


