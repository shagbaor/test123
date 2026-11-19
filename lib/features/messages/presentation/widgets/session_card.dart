import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/messages/presentation/providers/messages_notifier.dart';
import 'package:vorapicks/features/messages/presentation/widgets/role_badge.dart';

class SessionCard extends ConsumerWidget {
  const SessionCard({required this.sessionId, super.key});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(chatSessionProvider(sessionId));
    final timeStr = DateFormat('h:mm a').format(session.lastMessageTime);

    return InkWell(
      onTap: () {
        context.router.push(ChatDetailsRoute(sessionId: session.id));
      },
      borderRadius: BorderRadius.circular(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar + Status indicator
          Stack(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: context.colors.vpLightGrey,
                backgroundImage: NetworkImage(session.avatarUrl),
              ),
              if (session.isOnline)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: context.colors.vpSecondary,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: context.colors.vpWhite,
                        width: 2,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const Gap(16),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row: Name, Badge, Time
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              session.name,
                              style: context.semiBold16.copyWith(
                                color: context.colors.vpTextColor,
                                fontSize: 16,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Gap(8),
                          RoleBadge(role: session.partnerRole),
                        ],
                      ),
                    ),
                    Text(
                      timeStr,
                      style: context.regular12.copyWith(
                        color: context.colors.vpMuteText,
                      ),
                    ),
                  ],
                ),
                const Gap(6),

                // Bottom row: Last message, Unread badge
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        session.lastMessage,
                        style: context.regular14.copyWith(
                          color: context.colors.vpMuteText,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (session.unreadCount > 0) ...[
                      const Gap(8),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: context.colors.vpSecondary,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Center(
                          child: Text(
                            '${session.unreadCount}',
                            style: context.semiBold16.copyWith(
                              color: context.colors.vpWhite,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
