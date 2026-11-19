import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/auth/presentation/widgets/seller_merchant_card.dart';

@RoutePage()
class SellerMerchantTypePage extends ConsumerStatefulWidget {
  const SellerMerchantTypePage({super.key});

  @override
  ConsumerState<SellerMerchantTypePage> createState() =>
      _SellerMerchantTypePageState();
}

class _SellerMerchantTypePageState
    extends ConsumerState<SellerMerchantTypePage> {
  String? _selectedMerchantType;

  void _selectMerchantType(String type) {
    setState(() {
      _selectedMerchantType = type;
    });
  }

  Future<void> _continue() async {
    if (_selectedMerchantType == null) return;
    await ref
        .read(authNotifier.notifier)
        .completeSellerMerchantSelection(_selectedMerchantType);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.vpWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Step 2 of 4',
                    style: context.regular12.copyWith(
                      color: context.colors.vpMuteText,
                    ),
                  ),
                  Row(
                    children: List.generate(4, (index) {
                      final isActive = index == 1;
                      return Container(
                        width: 20,
                        height: 4,
                        margin: const EdgeInsets.only(left: 4),
                        decoration: BoxDecoration(
                          color: isActive
                              ? context.colors.walletGreen
                              : context.colors.vpStroke,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      );
                    }),
                  ),
                ],
              ),
              const Gap(16),
              AppBackButton(
                onTap: () {
                  ref.read(authNotifier.notifier).signOut();
                },
              ),
              const Gap(20),
              Text(
                'Choose your merchant type',
                style: context.semiBold24.copyWith(
                  color: context.colors.vpTextColor,
                ),
              ),
              const Gap(6),
              Text(
                'This helps us tailor your experience.',
                style: context.regular14.copyWith(
                  color: context.colors.vpMuteText,
                ),
              ),
              const Gap(28),
              Text(
                'Select merchant type',
                style: context.semiBold14.copyWith(
                  color: context.colors.vpTextColor,
                ),
              ),
              const Gap(14),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    SellerMerchantCard(
                      title: 'Restaurants Merchant',
                      subtitle:
                          'For restaurants, cafes, food joints, and cloud kitchens.',
                      icon: PhosphorIcons.cookingPot(),
                      iconBgColor: const Color(0xFFFFF3E0),
                      iconColor: const Color(0xFFE65100),
                      isSelected: _selectedMerchantType == 'restaurants',
                      onTap: () => _selectMerchantType('restaurants'),
                    ),
                    const Gap(16),
                    SellerMerchantCard(
                      title: 'Farm / Local Markets Merchant',
                      subtitle:
                          'For farmers, produce sellers, wholesalers, and local markets.',
                      icon: PhosphorIcons.storefront(),
                      iconBgColor: const Color(0xFFE8F5E9),
                      iconColor: const Color(0xFF2E7D32),
                      isSelected: _selectedMerchantType == 'farm_local_markets',
                      onTap: () => _selectMerchantType('farm_local_markets'),
                    ),
                    const Gap(28),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4F9F5),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: context.colors.walletGreen,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              PhosphorIcons.shieldCheck(
                                PhosphorIconsStyle.fill,
                              ),
                              color: context.colors.vpWhite,
                              size: 20,
                            ),
                          ),
                          const Gap(14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '100% Secure',
                                  style: context.semiBold14.copyWith(
                                    color: context.colors.vpTextColor,
                                  ),
                                ),
                                const Gap(2),
                                Text(
                                  'Your information is encrypted and safe with us.',
                                  style: context.regular12.copyWith(
                                    color: context.colors.vpMuteText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              AppButton(
                text: 'Continue',
                onPressed: _selectedMerchantType != null ? _continue : null,
              ),
              const Gap(16),
            ],
          ),
        ),
      ),
    );
  }
}
