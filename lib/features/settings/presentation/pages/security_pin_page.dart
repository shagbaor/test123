import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/core/widget/app_responsive_scroller.dart';
import 'package:vorapicks/features/settings/presentation/providers/security_pin_notifier.dart';
import 'package:vorapicks/features/settings/presentation/widgets/security_manage_tile.dart';
import 'package:vorapicks/features/wallet/presentation/providers/withdrawal_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/security_notice_card.dart';

@RoutePage()
class SecurityPinPage extends ConsumerWidget {
  const SecurityPinPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(securityPinProvider);
    final withdrawalState = ref.watch(withdrawalProvider);
    final isPinActive = withdrawalState.hasPin;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  const AppBackButton(),
                  const Gap(16),
                  Text(
                    'Security & PIN',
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
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Gap(16),
                      Center(
                        child: Column(
                          children: [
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
                            const Gap(16),
                            Text(
                              'Secure Your Withdrawals',
                              style: context.semiBold18.copyWith(
                                color: context.colors.vpTextColor,
                              ),
                            ),
                            const Gap(6),
                            Text(
                              'Your withdrawal PIN adds an extra layer of security\nto your account.',
                              style: context.regular12.copyWith(
                                color: context.colors.vpMuteText,
                                height: 1.4,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      const Gap(24),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: context.colors.vpWhite,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: context.colors.vpDivider),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'Withdrawal PIN',
                                  style: context.semiBold16.copyWith(
                                    color: context.colors.vpTextColor,
                                  ),
                                ),
                                const Gap(8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isPinActive
                                        ? context.colors.walletGreenBg
                                        : context.colors.walletRedBg,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    isPinActive ? 'Active' : 'Inactive',
                                    style: context.semiBold12.copyWith(
                                      color: isPinActive
                                          ? context.colors.walletGreenDark
                                          : context.colors.walletRed,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Icon(
                                  PhosphorIcons.caretRight(),
                                  color: context.colors.vpMuteText,
                                  size: 18,
                                ),
                              ],
                            ),
                            const Gap(4),
                            Text(
                              'Use your 6-digit PIN to authorize withdrawals.',
                              style: context.regular12.copyWith(
                                color: context.colors.vpMuteText,
                              ),
                            ),
                            if (isPinActive) ...[
                              const Gap(16),
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: context.colors.walletGreenBg,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: context.colors.walletGreen
                                            .withValues(alpha: 0.15),
                                      ),
                                      child: Icon(
                                        PhosphorIcons.lockSimple(),
                                        color: context.colors.walletGreenDark,
                                        size: 18,
                                      ),
                                    ),
                                    const Gap(12),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'PIN is set',
                                          style: context.medium14.copyWith(
                                            color: context.colors.vpTextColor,
                                          ),
                                        ),
                                        Text(
                                          '• • • • • •',
                                          style: context.semiBold16.copyWith(
                                            color: context.colors.vpMuteText,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Spacer(),
                                    Text(
                                      'Last updated: ${state.lastUpdated}',
                                      style: context.regular12.copyWith(
                                        color: context.colors.vpMuteText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const Gap(24),
                      Text(
                        'Manage PIN',
                        style: context.semiBold16.copyWith(
                          color: context.colors.vpTextColor,
                        ),
                      ),
                      const Gap(12),
                      Container(
                        decoration: BoxDecoration(
                          color: context.colors.vpWhite,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: context.colors.vpDivider),
                        ),
                        child: Column(
                          children: [
                            SecurityManageTile(
                              icon: PhosphorIcons.gear(),
                              iconBg: context.colors.walletGreenBg,
                              iconColor: context.colors.walletGreenDark,
                              title: 'Change PIN',
                              subtitle: 'Update your existing withdrawal PIN.',
                              onTap: () {
                                context.router.push(
                                  const CreateWithdrawalPinRoute(),
                                );
                              },
                            ),
                            Divider(
                              height: 1,
                              color: context.colors.vpDivider,
                            ),
                            SecurityManageTile(
                              icon: PhosphorIcons.key(),
                              iconBg: context.colors.walletOrangeBg,
                              iconColor: context.colors.walletOrange,
                              title: 'Forgot PIN?',
                              subtitle: 'Reset your PIN if you\'ve forgotten it.',
                              onTap: () {
                                context.router.push(
                                  const CreateWithdrawalPinRoute(),
                                );
                              },
                            ),
                            Divider(
                              height: 1,
                              color: context.colors.vpDivider,
                            ),
                            SecurityManageTile(
                              icon: PhosphorIcons.trash(),
                              iconBg: context.colors.walletRedBg,
                              iconColor: context.colors.walletRed,
                              title: 'Delete PIN',
                              subtitle: 'Remove your current withdrawal PIN.',
                              subtextAlert:
                                  'You\'ll need to set a new PIN to withdraw.',
                              onTap: () {
                                ref.read(withdrawalProvider.notifier).deletePin();
                                AppNotification.info('Withdrawal PIN removed.');
                              },
                            ),
                          ],
                        ),
                      ),
                      const Gap(24),
                      const SecurityNoticeCard(
                        title: 'Your security matters',
                        subtitle:
                            'Never share your PIN with anyone. Vorapicks will never ask for it.',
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


