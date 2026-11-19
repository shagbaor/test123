import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/date_time_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/user_profile_provider.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/dashboard_notifier.dart';

class FallbackDashboardContent extends ConsumerWidget {
  const FallbackDashboardContent({required this.role, super.key});

  final UserRole role;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);
    final user = ref.watch(userProfileProvider);
    final cardWidgets = state.cards
        .map<Widget>(
          (card) => Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(card, style: context.regular12),
            ),
          ),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('${role.displayName} Dashboard'),
        actions: [
          IconButton(
            onPressed: () {
              context.router.push(const RoleSelectionRoute());
            },
            icon: Icon(PhosphorIcons.arrowsLeftRight()),
          ),
          IconButton(
            onPressed: ref.read(authNotifier.notifier).signOut,
            icon: Icon(PhosphorIcons.signOut()),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            DateTime.now().ordinalFormat,
            style: context.regular14.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const Gap(10),
          Text(
            'Hello ${user?.displayName ?? "builder"} (${role.displayName})',
            style: context.medium20,
          ),
          const Gap(20),
          ...cardWidgets,
          const Gap(8),
          AppButton(
            onPressed: () => context.router.push(const ActivityFeedRoute()),
            text: 'Open paginated activity feed',
          ),
          const Gap(12),
          AppButton.secondary(
            onPressed: () => context.router.push(const SettingsRoute()),
            text: 'Open settings',
          ),
        ],
      ),
    );
  }
}
