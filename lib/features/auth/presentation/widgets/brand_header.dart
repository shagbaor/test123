import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/gen/assets.gen.dart';

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: context.colors.vpPrimary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Assets.images.logoWithbg.image(
            width: 48,
            height: 48,
          ),
        ),
        const Gap(12),

        // Assets.images.fullLogoPng.image(),
        // const Gap(12),
      ],
    );
  }
}
