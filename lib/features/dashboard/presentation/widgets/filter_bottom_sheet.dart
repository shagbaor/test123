import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/widget/app_bottom_sheet.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/dashboard/models/filter_state.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({required this.current, super.key});

  final FilterState current;

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late FilterState localFilter;

  static const _categories = [
    'Vegetables',
    'Fruits',
    'Grains',
    'Dairy',
    'Snacks',
    'Herbs',
    'Beverages',
  ];

  static const _farmTypes = [
    ('Organic', 'organic'),
    ('Local Farm', 'local'),
    ('Imported', 'imported'),
  ];

  @override
  void initState() {
    super.initState();
    localFilter = widget.current;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AppBottomSheet(
      title: 'Filter & Sort',
      trailing: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: colors.vpLightGrey,
            shape: BoxShape.circle,
          ),
          child: Icon(
            PhosphorIcons.x(),
            size: 18,
            color: colors.vpTextColor,
          ),
        ),
      ),
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categories section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('Categories', style: context.medium18),
          ),
          const Gap(12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _categories.map((category) {
                final isSelected = localFilter.categories.contains(category);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      localFilter = localFilter.toggleCategory(category);
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? colors.vpGreen : colors.vpWhite,
                      borderRadius: BorderRadius.circular(20),
                      border: isSelected
                          ? null
                          : Border.all(color: colors.vpStroke),
                    ),
                    child: Text(
                      category,
                      style: context.regular14.copyWith(
                        fontWeight: FontWeight.w500,
                        color: isSelected ? colors.vpWhite : colors.vpTextColor,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const Gap(24),

          // Price Range section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text('Price Range', style: context.medium18),
                const Spacer(),
                Text(
                  '${localFilter.priceRange.start.round().naira}'
                  ' — '
                  '${localFilter.priceRange.end.round().naira}',
                  style: context.semiBold16.copyWith(color: colors.vpGreen),
                ),
              ],
            ),
          ),
          const Gap(4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: RangeSlider(
              values: localFilter.priceRange,
              min: 500,
              max: 50000,
              divisions: 100,
              activeColor: colors.vpGreen,
              inactiveColor: colors.vpStroke,
              onChanged: (values) {
                setState(() {
                  localFilter = localFilter.copyWith(priceRange: values);
                });
              },
            ),
          ),
          const Gap(24),

          // Farm Type section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('Farm Type', style: context.medium18),
          ),
          const Gap(12),
          ..._farmTypes.map((entry) {
            final (label, key) = entry;
            final isSelected = localFilter.farmType.contains(key);
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    localFilter = localFilter.toggleFarmType(key);
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: isSelected ? colors.vpGreen : colors.vpWhite,
                          borderRadius: BorderRadius.circular(4),
                          border: isSelected
                              ? null
                              : Border.all(color: colors.vpStroke),
                        ),
                        child: isSelected
                            ? Icon(Icons.check, size: 14, color: colors.vpWhite)
                            : null,
                      ),
                      const Gap(12),
                      Text(label, style: context.regular14),
                    ],
                  ),
                ),
              ),
            );
          }),
          const Gap(24),

          // Availability section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('Availability', style: context.medium18),
          ),
          const Gap(12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              width: double.infinity,
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: colors.vpLightGrey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text('In Stock Only', style: context.medium16),
                  ),
                  Switch(
                    value: localFilter.inStockOnly,
                    activeThumbColor: colors.vpGreen,
                    inactiveTrackColor: colors.vpGray100,
                    onChanged: (value) {
                      setState(() {
                        localFilter = localFilter.copyWith(inStockOnly: value);
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const Gap(24),
        ],
      ),
      footer: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  localFilter = FilterState.defaults;
                });
              },
              child: Text(
                'Reset Filters',
                style: context.regular14.copyWith(color: colors.vpMuteText),
              ),
            ),
            const Spacer(),
            AppButton(
              onPressed: () => Navigator.pop(context, localFilter),
              text: 'Apply Filters',
            ),
          ],
        ),
      ),
    );
  }
}
