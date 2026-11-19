import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/auth/presentation/widgets/category_card.dart';
import 'package:vorapicks/gen/assets.gen.dart';

@RoutePage()
class BuyerCategorySelectionPage extends ConsumerStatefulWidget {
  const BuyerCategorySelectionPage({super.key});

  @override
  ConsumerState<BuyerCategorySelectionPage> createState() =>
      _BuyerCategorySelectionPageState();
}

class _BuyerCategorySelectionPageState
    extends ConsumerState<BuyerCategorySelectionPage> {
  String? _selectedCategory;

  void _onSelect(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  Future<void> _continue() async {
    if (_selectedCategory == null) return;
    await ref
        .read(authNotifier.notifier)
        .completeBuyerCategorySelection(_selectedCategory);
  }

  Future<void> _skip() async {
    await ref.read(authNotifier.notifier).completeBuyerCategorySelection(null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Gap(16),
              Align(
                alignment: Alignment.topLeft,
                child: AppBackButton(onTap: _skip),
              ),
              const Gap(24),
              Text(
                'What are you shopping\nfor today?',
                style: context.semiBold24,
              ),
              const Gap(8),
              Text(
                'Join thousands buying fresh daily',
                style: context.regular14.copyWith(
                  color: context.colors.vpMuteText,
                ),
              ),
              const Gap(32),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    CategoryCard(
                      title: 'Fresh Farm Produce',
                      description:
                          'Order fresh vegetables, fruits, grains, dairy & more — straight from local farmers.',
                      badgeLabel: 'Farm & Dairy',
                      badgeIcon: PhosphorIcons.plant(),
                      asset: Assets.images.fromFarm,
                      isSelected: _selectedCategory == 'farm_dairy',
                      onTap: () => _onSelect('farm_dairy'),
                      bottomDetails: const [
                        DetailItem(
                          icon: PhosphorIconsDuotone.leaf,
                          label: '100% organic',
                        ),
                        DetailItem(
                          icon: PhosphorIconsDuotone.timer,
                          label: 'Same-day delivery',
                        ),
                      ],
                    ),
                    const Gap(20),
                    CategoryCard(
                      title: 'Order from Restaurants',
                      description:
                          'Discover local restaurants, fast food, grills & more — delivered hot to your door.',
                      badgeLabel: 'Restaurants',
                      badgeIcon: PhosphorIcons.forkKnife(),
                      asset: Assets.images.fromRestaurants,
                      isSelected: _selectedCategory == 'restaurants',
                      onTap: () => _onSelect('restaurants'),
                      bottomDetails: [
                        DetailItem(
                          icon: PhosphorIconsDuotone.storefront,
                          label: '50+ restaurants',
                          color: context.colors.iconOrange,
                        ),
                        DetailItem(
                          icon: PhosphorIconsDuotone.motorcycle,
                          label: 'Fast delivery',
                          color: context.colors.iconOrange,
                        ),
                      ],
                    ),
                    const Gap(24),
                  ],
                ),
              ),
              const Gap(16),
              AppButton(
                onPressed: _selectedCategory != null ? _continue : null,
                backgroundColor: _selectedCategory != null
                    ? context.colors.vpSecondary
                    : context.colors.vpLightGrey,
                foregroundColor: _selectedCategory != null
                    ? context.colors.vpWhite
                    : context.colors.vpMuteText,
                text: 'Select one to continue',
              ),
              const Gap(16),
              TextButton(
                onPressed: _skip,
                style: TextButton.styleFrom(
                  foregroundColor: context.colors.vpMuteText,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                ),
                child: Text(
                  'Skip',
                  style: context.semiBold16.copyWith(
                    color: context.colors.vpMuteText,
                    fontSize: 15,
                  ),
                ),
              ),
              const Gap(16),
            ],
          ),
        ),
      ),
    );
  }
}
