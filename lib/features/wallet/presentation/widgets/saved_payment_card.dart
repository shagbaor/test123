import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/color_token_extensions.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/wallet/models/saved_payment_method.dart';
import 'package:vorapicks/features/wallet/presentation/providers/saved_payment_methods_notifier.dart';

class SavedPaymentCard extends ConsumerWidget {
  const SavedPaymentCard({
    required this.methodId,
    super.key,
  });

  final String methodId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final method = ref.watch(
      savedPaymentMethodsProvider.select(
        (s) => s.methods.firstWhere(
          (m) => m.id == methodId,
          orElse: () => const SavedPaymentMethod(
            id: '',
            type: SavedPaymentMethodType.visa,
            name: '',
            number: '',
          ),
        ),
      ),
    );

    if (method.id.isEmpty) {
      return const SizedBox.shrink();
    }

    final backgroundColor = context.colorFromToken(
      method.backgroundColorToken,
    );
    final gradientTokens = method.gradientTokens;
    final gradient = gradientTokens != null
        ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientTokens
                .map((token) => context.colorFromToken(token))
                .toList(),
          )
        : null;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.vpStroke),
        boxShadow: [
          BoxShadow(
            color: context.colors.gray50,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Card top details panel
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: gradient == null ? backgroundColor : null,
              gradient: gradient,
            ),
            child: method.type == SavedPaymentMethodType.bank
                ? Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          PhosphorIcons.bank(),
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const Gap(16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              method.name,
                              style: context.semiBold16.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            const Gap(2),
                            Text(
                              method.number,
                              style: context.regular12.copyWith(
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            method.number,
                            style: context.semiBold20.copyWith(
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                          ),
                          Text(
                            method.brandName,
                            style: context.semiBold16.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const Gap(12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (method.expiry != null)
                            Text(
                              method.expiry!,
                              style: context.regular12.copyWith(
                                color: Colors.white.withValues(alpha: 0.7),
                              ),
                            )
                          else
                            const SizedBox.shrink(),
                          if (method.isDefault)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Default',
                                style: context.regular12.copyWith(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const Gap(16),
                      Text(
                        method.name,
                        style: context.medium16.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
          ),
          // Card bottom action panel
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: context.colors.vpWhite,
              border: Border(
                top: BorderSide(color: context.colors.vpStroke),
              ),
            ),
            child: method.isDefault
                ? AppButton.secondary(
                    text: 'Remove',
                    foregroundColor: context.colors.vpRed,
                    borderSide: BorderSide(
                      color: context.colors.vpRed.withValues(alpha: 0.3),
                    ),
                    onPressed: () {
                      ref
                          .read(savedPaymentMethodsProvider.notifier)
                          .remove(methodId);
                      AppNotification.success('Payment method removed');
                    },
                    height: 40,
                    borderRadius: BorderRadius.circular(12),
                  )
                : Row(
                    children: [
                      Expanded(
                        child: AppButton.secondary(
                          text: 'Set Default',
                          foregroundColor: context.colors.vpTextColor,
                          borderSide: BorderSide(
                            color: context.colors.vpStroke,
                          ),
                          onPressed: () {
                            ref
                                .read(savedPaymentMethodsProvider.notifier)
                                .setDefault(methodId);
                            AppNotification.success(
                              'Default payment method updated',
                            );
                          },
                          height: 40,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      const Gap(12),
                      Expanded(
                        child: AppButton.secondary(
                          text: 'Remove',
                          foregroundColor: context.colors.vpRed,
                          borderSide: BorderSide(
                            color: context.colors.vpRed.withValues(alpha: 0.3),
                          ),
                          onPressed: () {
                            ref
                                .read(savedPaymentMethodsProvider.notifier)
                                .remove(methodId);
                            AppNotification.success('Payment method removed');
                          },
                          height: 40,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
