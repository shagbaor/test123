import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_shimmer.dart';
import 'package:vorapicks/core/widget/empty_state_widget.dart';
import 'package:vorapicks/features/messages/models/messages_state.dart';
import 'package:vorapicks/features/messages/presentation/providers/messages_notifier.dart';
import 'package:vorapicks/features/messages/presentation/widgets/session_card.dart';

@RoutePage()
class MessagesPage extends ConsumerWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(messagesProvider);
    final notifier = ref.read(messagesProvider.notifier);
    final sessions = state.filteredSessions;

    return Scaffold(
      backgroundColor: context.colors.vpWhite,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Text(
                'Message',
                style: context.semiBold32.copyWith(
                  color: context.colors.vpTextColor,
                  fontSize: 28,
                ),
              ),
            ),

            // Filter Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: ChatFilter.values.map((filter) {
                  final isSelected = state.filter == filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: InkWell(
                      onTap: () => notifier.setFilter(filter),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? context.colors.vpSecondary
                              : context.colors.vpLightGrey,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          filter.displayName,
                          style: context.medium16.copyWith(
                            color: isSelected
                                ? context.colors.vpWhite
                                : context.colors.vpMuteText,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const Gap(10),

            // Sessions List, loading, error, and empty state checks
            Expanded(
              child: state.isLoading
                  ? ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return AppShimmer(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 28,
                                  backgroundColor: context.colors.vpWhite,
                                ),
                                const Gap(16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 120,
                                        height: 16,
                                        color: context.colors.vpWhite,
                                      ),
                                      const Gap(8),
                                      Container(
                                        width: double.infinity,
                                        height: 14,
                                        color: context.colors.vpWhite,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    )
                  : state.error != null
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                state.error!,
                                style: context.regular14.copyWith(color: context.colors.vpRed),
                                textAlign: TextAlign.center,
                              ),
                              const Gap(12),
                              TextButton(
                                onPressed: notifier.refresh,
                                child: const Text('Try Again'),
                              ),
                            ],
                          ),
                        )
                      : sessions.isEmpty
                          ? EmptyStateWidget(
                              icon: PhosphorIcons.chat(),
                              title: 'No Messages Yet',
                              subtitle: 'Chat logs appear here.',
                            )
                          : RefreshIndicator(
                              onRefresh: notifier.refresh,
                              color: context.colors.vpSecondary,
                              child: ListView.separated(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                itemCount: sessions.length,
                                separatorBuilder: (context, index) => const Gap(24),
                                itemBuilder: (context, index) {
                                  return SessionCard(sessionId: sessions[index].id);
                                },
                              ),
                            ),
            ),
          ],
        ),
      ),
    );
  }
}
