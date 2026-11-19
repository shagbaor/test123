import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/features/wallet/models/wallet_state.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({
    required this.transaction,
    super.key,
  });

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    final isCredit = transaction.isCredit;

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.colors.vpStroke,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isCredit
                  ? context.colors.walletGreenBg
                  : context.colors.walletRedBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              isCredit
                  ? PhosphorIcons.arrowCircleDown()
                  : PhosphorIcons.arrowCircleUp(),
              color: isCredit
                  ? context.colors.walletGreen
                  : context.colors.walletRed,
              size: 15,
            ),
          ),
          const Gap(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  transaction.title,
                  style: context.regular12.copyWith(
                    color: context.colors.vpTextColor,
                    fontWeight: .w600,
                    fontSize: 13,
                  ),
                ),
                const Gap(3),
                Text(
                  transaction.date,
                  style: context.regular12.copyWith(
                    color: context.colors.vpMuteText,
                  ),
                ),
              ],
            ),
          ),
          const Gap(16),
          Text(
            '${isCredit ? '+' : '-'}${transaction.amount.naira}',
            style: context.regular14.copyWith(
              color: isCredit
                  ? context.colors.walletGreen
                  : context.colors.walletRed,
              fontWeight: .w600,
            ),
          ),
        ],
      ),
    );
  }
}
