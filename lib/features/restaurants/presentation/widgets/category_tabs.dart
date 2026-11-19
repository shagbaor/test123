import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/restaurants/models/restaurant.dart';

class CategoryTabs extends StatelessWidget {
  const CategoryTabs({
    required this.categories,
    required this.selectedId,
    required this.onTap,
    super.key,
  });

  final List<MenuCategory> categories;
  final String selectedId;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const Gap(8),
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected = cat.id == selectedId;
          return GestureDetector(
            onTap: () => onTap(cat.id),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? context.colors.walletGreenBg
                    : context.colors.vpWhite,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? context.colors.walletGreen
                      : context.colors.vpStroke,
                  width: isSelected ? 1.5 : 1.0,
                ),
              ),
              child: Text(
                cat.name,
                style: context.regular14.copyWith(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? context.colors.walletGreen
                      : context.colors.vpTextColor,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
