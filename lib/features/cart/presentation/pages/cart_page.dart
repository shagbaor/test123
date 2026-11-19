import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_shimmer.dart';
import 'package:vorapicks/features/cart/presentation/providers/cart_notifier.dart';
import 'package:vorapicks/features/cart/presentation/providers/split_bill_notifier.dart';
import 'package:vorapicks/features/cart/presentation/sheets/split_bill_sheet.dart';
import 'package:vorapicks/features/cart/presentation/widgets/cart_empty_state.dart';
import 'package:vorapicks/features/cart/presentation/widgets/cart_item_card.dart';
import 'package:vorapicks/features/cart/presentation/widgets/cost_breakdown_card.dart';
import 'package:vorapicks/features/cart/presentation/widgets/coupon_section.dart';
import 'package:vorapicks/features/cart/presentation/widgets/split_bill_card.dart';

@RoutePage()
class CartPage extends ConsumerStatefulWidget {
  const CartPage({super.key});

  @override
  ConsumerState<CartPage> createState() => _CartPageState();
}

class _CartPageState extends ConsumerState<CartPage> {
  late final TextEditingController _couponController;

  @override
  void initState() {
    super.initState();
    _couponController = TextEditingController();
  }

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(cartProvider);
    final cart = state.cart;
    final splitState = ref.watch(splitBillProvider);
    final total = cart?.total.amount ?? 0.0;
    final isSplitInvalid = splitState.isActive && !splitState.isValid(total);

    return Scaffold(
      body: Column(
        children: [
          const Gap(55),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                const AppBackButton(),
                const Gap(16),
                Text('Cart', style: context.semiBold20),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: cart == null && state.isLoading
                  ? ListView.separated(
                      itemCount: 3,
                      separatorBuilder: (_, _) => const Gap(16),
                      itemBuilder: (_, _) => const AppShimmer(
                        child: ShimmerBox(
                          width: double.infinity,
                          height: 100,
                          borderRadius: 16,
                        ),
                      ),
                    )
                  : cart == null || cart.isEmpty
                  ? const CartEmptyState()
                  : ListView(
                      padding: .zero,
                      children: [
                        ListView.separated(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: cart.items.length,
                          separatorBuilder: (context, index) => const Gap(16),
                          itemBuilder: (context, index) {
                            final item = cart.items[index];
                            return CartItemCard(
                              itemId: item.id,
                            );
                          },
                        ),
                        const Gap(16),
                        const SplitBillCard(),
                        const Gap(20),
                        CouponSection(couponController: _couponController),
                        const Gap(20),
                        CostBreakdownCard(cart: cart),
                        const Gap(20),
                      ],
                    ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: cart == null || cart.isEmpty
          ? null
          : SafeArea(
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: context.colors.vpStroke),
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20).copyWith(
                  top: 10,
                ),
                child: AppButton(
                  onPressed: isSplitInvalid
                      ? () {
                          ref
                              .read(splitBillDraftProvider.notifier)
                              .enterSetupMode();
                          context.showBottomSheet(
                            child: const SplitBillSheet(),
                          );
                        }
                      : () => context.router.push(
                          const DeliveryDetailsRoute(),
                        ),
                  isLoading: state.isLoading,
                  text: isSplitInvalid
                      ? 'Review Split Allocations'
                      : (splitState.isActive
                            ? 'Proceed to Pay ${splitState.initiatorAmount.naira}'
                            : 'Proceed to Pay ${cart.total.formatted}'),
                ),
              ),
            ),
    );
  }
}
