import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/profile/presentation/providers/profile_notifier.dart';
import 'package:vorapicks/gen/assets.gen.dart';

class ProfileHeader extends ConsumerWidget {
  const ProfileHeader({this.onEditTap, super.key});

  final VoidCallback? onEditTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(profileProvider);

    return Row(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFFB4C6FF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Assets.images.avatar.image(),
              ),
            ),
            Positioned(
              bottom: -2,
              right: -2,
              child: Container(
                padding: const EdgeInsets.all(1.5),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  PhosphorIcons.checkCircle(PhosphorIconsStyle.fill),
                  color: context.colors.vpGreen,
                  size: 16,
                ),
              ),
            ),
          ],
        ),
        const Gap(16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                state.displayName,
                style: context.regular14.copyWith(
                  color: context.colors.vpTextColor,
                  fontWeight: .w700,
                  fontSize: 16,
                ),
              ),
              const Gap(2),
              Text(
                state.email,
                style: context.regular14.copyWith(
                  color: context.colors.vpMuteText,
                ),
              ),
              Text(
                state.memberSince,
                style: context.regular12.copyWith(
                  color: context.colors.vpMuteText,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onEditTap,
          icon: Icon(
            PhosphorIcons.pencilSimpleLine(),
            color: context.colors.vpIconColor,
            size: 20,
          ),
        ),
      ],
    );
  }
}
