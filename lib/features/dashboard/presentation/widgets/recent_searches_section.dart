import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/search_notifier.dart';

class RecentSearchesSection extends ConsumerWidget {
  const RecentSearchesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(searchProvider);
    final notifier = ref.read(searchProvider.notifier);
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Searches',
                style: context.semiBold20.copyWith(
                  fontSize: 18,
                  color: colors.vpTextColor,
                ),
              ),
              TextButton(
                onPressed: notifier.clearRecentSearches,
                child: Text(
                  'Clear All',
                  style: context.regular14.copyWith(
                    color: colors.vpGreen,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const Gap(12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: state.recentSearches.map((term) {
              return GestureDetector(
                onTap: () => notifier.search(term),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colors.vpLightGrey,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    term,
                    style: context.regular14.copyWith(
                      color: colors.vpTextColor,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
