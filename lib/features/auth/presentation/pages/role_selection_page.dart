import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/user_profile_provider.dart';
import 'package:vorapicks/features/auth/presentation/widgets/role_card.dart';

@RoutePage()
class RoleSelectionPage extends ConsumerWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfile = ref.watch(userProfileProvider);
    final availableRoles = userProfile?.availableRoles ?? [
      UserRole.buyer,
      UserRole.seller,
      UserRole.rider,
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(16),
              const AppBackButton(),
              const Gap(24),
              Text(
                'Choose your role',
                style: context.semiBold24.copyWith(
                  color: context.colors.vpTextColor,
                ),
              ),
              const Gap(4),
              Text(
                'How will you use Vorapicks?',
                style: context.regular14.copyWith(
                  color: context.colors.vpMuteText,
                ),
              ),
              const Gap(24),
              Expanded(
                child: ListView.separated(
                  itemCount: availableRoles.length,
                  separatorBuilder: (_, _) => const Gap(12),
                  itemBuilder: (context, index) {
                    final role = availableRoles[index];
                    return RoleCard(
                      role: role,
                      isSelected: false,
                      onTap: () => _selectRole(ref, role),
                    );
                  },
                ),
              ),
              const Gap(24),
            ],
          ),
        ),
      ),
    );
  }

  void _selectRole(WidgetRef ref, UserRole role) {
    ref.read(authNotifier.notifier).selectRole(role);
  }
}
