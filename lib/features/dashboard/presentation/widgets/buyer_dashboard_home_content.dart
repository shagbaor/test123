import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/home_notifier.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/buyer_dashboard_loading_skeleton.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/buyer_dashboard_products_section.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/buyer_dashboard_restaurants_section.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/flash_deals_card.dart';

class BuyerDashboardHomeContent extends ConsumerWidget {
  const BuyerDashboardHomeContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeProvider);
    final notifier = ref.read(homeProvider.notifier);

    return Scaffold(
      backgroundColor: context.colors.vpWhite,
      body: SafeArea(
        child: state.isLoading && state.products.isEmpty
            ? const BuyerDashboardLoadingSkeleton()
            : RefreshIndicator(
                color: context.colors.vpGreen,
                onRefresh: notifier.refresh,
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    const Gap(16),
                    // Inline Header
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: context.colors.vpSecondary,
                          child: Icon(
                            PhosphorIcons.user(),
                            color: context.colors.vpWhite,
                          ),
                        ),
                        const Gap(12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Welcome, Sam', style: context.medium16),
                              Text(
                                'What fresh picks do you need today?',
                                style: context.regular12.copyWith(
                                  color: context.colors.vpMuteText,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            PhosphorIcons.star(),
                            color: context.colors.vpTextColor,
                            size: 23,
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              context.router.push(const CartRoute()),
                          icon: Icon(
                            PhosphorIcons.shoppingCart(),
                            color: context.colors.vpTextColor,
                            size: 23,
                          ),
                        ),
                      ],
                    ),
                    const Gap(16),
                    // Inline Search Bar
                    GestureDetector(
                      onTap: () => context.router.push(const SearchRoute()),
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        height: 52,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: context.colors.vpWhite,
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            color: context.colors.vpStroke,
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              PhosphorIcons.magnifyingGlass(),
                              color: context.colors.vpMuteText,
                            ),
                            const Gap(10),
                            Expanded(
                              child: TextField(
                                readOnly: true,
                                decoration: InputDecoration(
                                  hintText: 'Search for rice, meals...',
                                  hintStyle: context.regular12.copyWith(
                                    color: context.colors.vpMuteText,
                                    fontSize: 15,
                                  ),
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Gap(24),
                    // Inline Categories Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Categories',
                              style: context.semiBold20.copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: context.colors.vpTextColor,
                              ),
                            ),
                            AppButton.ghost(
                              text: 'See all',
                              onPressed: () {},
                              width: 80,
                              height: 36,
                              padding: EdgeInsets.zero,
                              foregroundColor: context.colors.vpSecondary,
                            ),
                          ],
                        ),
                        const Gap(12),
                        SizedBox(
                          height: 84,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.categories.length,
                            separatorBuilder: (_, _) => const Gap(16),
                            itemBuilder: (context, index) {
                              final cat = state.categories[index];
                              final isSelected =
                                  cat.id == state.selectedCategoryId;
                              return GestureDetector(
                                onTap: () => notifier.filterByCategory(cat.id),
                                child: Column(
                                  children: [
                                    Container(
                                      width: 56,
                                      height: 56,
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? context.colors.vpGreen
                                            : context.colors.vpLightGrey,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        switch (cat.iconName) {
                                          'grid' => PhosphorIcons.squaresFour(),
                                          'leaf' => PhosphorIcons.leaf(),
                                          'apple' => PhosphorIcons.flower(),
                                          'wheat' => PhosphorIcons.grains(),
                                          'cup' => PhosphorIcons.coffee(),
                                          _ => PhosphorIcons.squaresFour(),
                                        },
                                        color: isSelected
                                            ? context.colors.vpWhite
                                            : context.colors.vpIconColor,
                                        size: 24,
                                      ),
                                    ),
                                    const Gap(8),
                                    Text(
                                      cat.name,
                                      style: context.regular12.copyWith(
                                        fontSize: 12,
                                        color: isSelected
                                            ? context.colors.vpGreen
                                            : context.colors.vpMuteText,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const Gap(24),
                    const FlashDealsCard(),
                    const Gap(24),
                    const BuyerDashboardProductsSection(),
                    const Gap(32),
                    const BuyerDashboardRestaurantsSection(),
                    const Gap(32),
                  ],
                ),
              ),
      ),
    );
  }
}
