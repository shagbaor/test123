import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/current_role_provider.dart';
import 'package:vorapicks/features/wallet/presentation/providers/wallet_notifier.dart';

class WalletBalanceCard extends ConsumerWidget {
  const WalletBalanceCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balance = ref.watch(walletProvider.select((s) => s.balance));
    final role = ref.watch(currentRoleProvider);
    final isBuyer = role == UserRole.buyer;
    final canWithdraw = role == UserRole.seller || role == UserRole.rider;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            context.colors.vpPrimary,
            context.colors.walletGreenDark,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      PhosphorIcons.wallet(),
                      color: Colors.white,
                      size: 18,
                    ),
                    const Gap(8),
                    Text(
                      'Vorapicks Wallet',
                      style: context.semiBold16.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const Gap(12),
                Text(
                  balance.naira,
                  style: context.semiBold24.copyWith(
                    color: Colors.white,
                    fontSize: 28,
                  ),
                ),
                const Gap(6),
                Text(
                  'Available Balance',
                  style: context.regular14.copyWith(
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
                const Gap(8),
                AppButton(
                  text: canWithdraw ? 'Withdraw Earnings' : 'Top Up',
                  onPressed: canWithdraw
                      ? () {
                          context.router.push(const WithdrawalRoute());
                        }
                      : isBuyer
                      ? () {
                          context.router.push(const AddMoneyRoute());
                        }
                      : null,
                  height: 44,
                  backgroundColor: Colors.white.withValues(alpha: 0.2),
                  foregroundColor: Colors.white,
                  icon: Icon(
                    canWithdraw
                        ? PhosphorIcons.arrowUpRight()
                        : PhosphorIcons.plusCircle(),
                    size: 18,
                    color: Colors.white,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
