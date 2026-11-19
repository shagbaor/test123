import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/checkout/models/checkout_state.dart';
import 'package:vorapicks/features/checkout/presentation/providers/checkout_notifier.dart';

@RoutePage()
class BankTransferPage extends ConsumerStatefulWidget {
  const BankTransferPage({super.key});

  @override
  ConsumerState<BankTransferPage> createState() => _BankTransferPageState();
}

class _BankTransferPageState extends ConsumerState<BankTransferPage> {
  @override
  void initState() {
    super.initState();
    final state = ref.read(checkoutProvider);
    if (state.escrowBankOptions.isEmpty) {
      ref.read(checkoutProvider.notifier).loadEscrowBankOptions();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(checkoutProvider);
    final notifier = ref.read(checkoutProvider.notifier);
    final selectedBank = state.selectedBank;
    final total = state.orderSummary?.total;

    ref.listen<CheckoutState>(checkoutProvider, (prev, next) {
      if (prev?.step == CheckoutStep.bankTransfer &&
          next.step == CheckoutStep.processing) {
        context.router.push(const PaymentProcessingRoute());
      }
    });

    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: Text('Bank Transfer', style: context.semiBold20),
        elevation: 0,
        backgroundColor: context.colors.vpWhite,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Amount banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: context.colors.vpGreen,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    'Transfer exactly',
                    style: context.regular14.copyWith(
                      color: context.colors.vpWhite,
                    ),
                  ),
                  const Gap(4),
                  Text(
                    total?.formatted ?? '',
                    style: context.semiBold24.copyWith(
                      color: context.colors.vpWhite,
                    ),
                  ),
                  const Gap(4),
                  Text(
                    'Any other amount will delay processing',
                    style: context.regular12.copyWith(
                      color: context.colors.vpWhite.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),

            const Gap(24),

            // Select Receiving Bank
            Text('Select Receiving Bank', style: context.medium16),
            const Gap(12),
            Row(
              children: state.escrowBankOptions.map((bank) {
                final isSelected = state.selectedBankId == bank.id;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: bank == state.escrowBankOptions.last ? 0 : 8,
                    ),
                    child: GestureDetector(
                      onTap: () => notifier.selectBank(bank.id),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: context.colors.vpWhite,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? context.colors.vpGreen
                                : context.colors.vpStroke,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: Color(bank.bankColorValue),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                PhosphorIcons.bank(),
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                            const Gap(8),
                            Flexible(
                              child: Text(
                                bank.bankName,
                                style: context.regular14,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const Gap(24),

            // Account details card
            if (selectedBank != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: context.colors.vpWhite,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: context.colors.vpStroke),
                ),
                child: Column(
                  children: [
                    _AccountDetailRow(
                      label: 'Bank Name',
                      value: selectedBank.account.bankName,
                    ),
                    const Gap(16),
                    _AccountDetailRow(
                      label: 'Account Number',
                      value: selectedBank.account.accountNumber,
                    ),
                    const Gap(16),
                    _AccountDetailRow(
                      label: 'Account Name',
                      value: selectedBank.account.accountName,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: state.isConfirmingTransfer
                  ? null
                  : notifier.confirmTransfer,
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.vpGreen,
                foregroundColor: context.colors.vpWhite,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: state.isConfirmingTransfer
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: context.colors.vpWhite,
                      ),
                    )
                  : Text(
                      "I've Made the Transfer",
                      style: context.semiBold16.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: context.colors.vpWhite,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AccountDetailRow extends StatelessWidget {
  const _AccountDetailRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: context.regular12.copyWith(
                  color: context.colors.vpMuteText,
                ),
              ),
              const Gap(4),
              Text(
                value,
                style: context.semiBold16.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            Clipboard.setData(ClipboardData(text: value));
            AppNotification.success('Copied to clipboard');
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: context.colors.vpLightGrey,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(PhosphorIcons.copy(), size: 16, color: context.colors.vpTextColor),
                const Gap(4),
                Text('Copy', style: context.regular12),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
