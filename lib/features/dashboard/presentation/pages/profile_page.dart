import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/user_profile_provider.dart';

@RoutePage()
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProfileProvider);
    final email = user?.email ?? 'hello@samdev.dev';
    final displayName = user?.displayName ?? 'Template Owner';

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Gap(16),
            // User Profile Info Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: context.colors.vpWhite,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: context.colors.vpStroke,
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: context.colors.vpSecondary,
                    child: Icon(
                      PhosphorIcons.user(),
                      color: context.colors.vpWhite,
                      size: 32,
                    ),
                  ),
                  const Gap(16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName,
                          style: context.semiBold24.copyWith(
                            fontSize: 18,
                            color: context.colors.vpTextColor,
                          ),
                        ),
                        const Gap(4),
                        Text(
                          email,
                          style: context.regular14.copyWith(
                            color: context.colors.vpMuteText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Gap(24),

            // Settings Section
            Text(
              'Settings',
              style: context.semiBold16.copyWith(
                color: context.colors.vpTextColor,
                fontSize: 16,
              ),
            ),
            const Gap(12),
            Container(
              decoration: BoxDecoration(
                color: context.colors.vpWhite,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: context.colors.vpStroke,
                  width: 1.5,
                ),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      PhosphorIcons.arrowsLeftRight(),
                      color: context.colors.vpTextColor,
                    ),
                    title: Text(
                      'Switch Role',
                      style: context.medium16.copyWith(
                        color: context.colors.vpTextColor,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: Text(
                      'Switch between Buyer, Seller, Rider',
                      style: context.regular12.copyWith(
                        color: context.colors.vpMuteText,
                      ),
                    ),
                    trailing: Icon(
                      PhosphorIcons.caretRight(),
                      color: context.colors.vpMuteText,
                    ),
                    onTap: () {
                      context.router.push(const RoleSelectionRoute());
                    },
                  ),
                  Divider(height: 1, color: context.colors.vpStroke),
                  ListTile(
                    leading: Icon(PhosphorIcons.signOut(), color: context.colors.vpRed),
                    title: Text(
                      'Sign Out',
                      style: context.medium16.copyWith(
                        color: context.colors.vpRed,
                        fontSize: 14,
                      ),
                    ),
                    onTap: () {
                      ref.read(authNotifier.notifier).signOut();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
