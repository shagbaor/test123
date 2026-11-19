import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class SearchEmptyState extends StatelessWidget {
  const SearchEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            PhosphorIcons.magnifyingGlass(),
            size: 80,
            color: colors.vpMuteText,
          ),
          const Gap(16),
          Text(
            'No products found',
            style: context.semiBold16.copyWith(
              fontSize: 18,
              color: colors.vpTextColor,
            ),
          ),
          const Gap(8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'Try searching with another keyword or browse our categories.',
              textAlign: TextAlign.center,
              style: context.regular14.copyWith(
                fontSize: 15,
                color: colors.vpMuteText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
