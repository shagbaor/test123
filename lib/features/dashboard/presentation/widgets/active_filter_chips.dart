import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/search_notifier.dart';

class ActiveFilterChips extends ConsumerWidget {
  const ActiveFilterChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(searchProvider);
    final notifier = ref.read(searchProvider.notifier);
    final filter = state.filterState;
    final chips = <Widget>[];

    for (final category in filter.categories) {
      chips.add(
        _FilterChip(
          label: category,
          onRemove: () => notifier.removeCategory(category),
        ),
      );
    }

    for (final farmType in filter.farmType) {
      chips.add(
        _FilterChip(
          label: farmType,
          onRemove: () => notifier.removeFarmType(farmType),
        ),
      );
    }

    if (filter.inStockOnly) {
      chips.add(
        _FilterChip(
          label: 'In Stock Only',
          onRemove: notifier.removeInStockFilter,
        ),
      );
    }

    if (filter.priceRange != const RangeValues(500, 50000)) {
      chips.add(
        _FilterChip(
          label: 'Under ${filter.priceRange.end.toInt().naira}',
          onRemove: notifier.removePriceFilter,
        ),
      );
    }

    return SizedBox(
      height: 42,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: chips.length,
        separatorBuilder: (_, _) => const Gap(8),
        itemBuilder: (_, index) => chips[index],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.onRemove});

  final String label;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colors.vpGreen,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: context.regular14.copyWith(
              fontSize: 13,
              color: colors.vpWhite,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Gap(6),
          GestureDetector(
            onTap: onRemove,
            child: Icon(
              PhosphorIcons.x(),
              color: colors.vpWhite,
              size: 14,
            ),
          ),
        ],
      ),
    );
  }
}
