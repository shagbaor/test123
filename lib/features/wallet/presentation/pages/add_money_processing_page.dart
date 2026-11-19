import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/wallet/presentation/providers/add_money_notifier.dart';

@RoutePage()
class AddMoneyProcessingPage extends ConsumerStatefulWidget {
  const AddMoneyProcessingPage({super.key});

  @override
  ConsumerState<AddMoneyProcessingPage> createState() =>
      _AddMoneyProcessingPageState();
}

class _AddMoneyProcessingPageState
    extends ConsumerState<AddMoneyProcessingPage> {
  bool _isProcessing = true;

  @override
  void initState() {
    super.initState();
    _processPayment();
  }

  Future<void> _processPayment() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        _isProcessing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(addMoneyProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _isProcessing
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: context.colors.walletAmberBg,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          PhosphorIcons.wallet(),
                          color: context.colors.walletAmber,
                          size: 48,
                        ),
                      ),
                      const Gap(24),
                      Text(
                        'Processing Payment',
                        style: context.semiBold20.copyWith(
                          color: context.colors.vpTextColor,
                        ),
                      ),
                      const Gap(8),
                      Text(
                        'Please wait while we securely credit your wallet...',
                        style: context.regular14.copyWith(
                          color: context.colors.vpMuteText,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: context.colors.walletGreenBg,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          PhosphorIcons.checkCircle(),
                          color: context.colors.walletGreen,
                          size: 48,
                        ),
                      ),
                      const Gap(24),
                      Text(
                        'Wallet Topped Up!',
                        style: context.semiBold20.copyWith(
                          color: context.colors.vpTextColor,
                        ),
                      ),
                      const Gap(8),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: context.regular14.copyWith(
                            color: context.colors.vpMuteText,
                          ),
                          children: [
                            TextSpan(
                              text: state.effectiveAmount.naira,
                              style: context.semiBold16.copyWith(
                                color: context.colors.walletGreen,
                              ),
                            ),
                            const TextSpan(
                              text: ' has been added to your Vorapicks Wallet',
                            ),
                          ],
                        ),
                      ),
                      const Gap(24),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: context.colors.vpLightGrey,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'New Balance',
                              style: context.regular14.copyWith(
                                color: context.colors.vpMuteText,
                              ),
                            ),
                            const Gap(4),
                            Text(
                              (24.50 + state.effectiveAmount).naira,
                              style: context.semiBold24.copyWith(
                                color: context.colors.vpTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Gap(32),
                      AppButton(
                        text: 'Start Shopping',
                        onPressed: () {
                          ref.read(addMoneyProvider.notifier).clearSelection();
                          context.router.popUntilRoot();
                        },
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
