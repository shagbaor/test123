import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/search_notifier.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/search_product_card.dart';

class SearchResultsList extends ConsumerWidget {
  const SearchResultsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(searchProvider);
    final colors = context.colors;
    final results = state.results;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Result Suggestions',
            style: context.semiBold20.copyWith(color: colors.vpTextColor),
          ),
          const Gap(4),
          Text(
            '${results.length} Items found',
            style: context.regular14.copyWith(
              color: colors.vpGreen,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Gap(12),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.68,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
              ),
              itemCount: results.length,
              itemBuilder: (context, index) {
                return SearchProductCard(product: results[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
