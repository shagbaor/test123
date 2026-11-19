import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/messages/models/chat_message.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({required this.message, super.key});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final isMe = message.isMe;
    final timeStr = DateFormat('h:mm a').format(message.timestamp);

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        constraints: BoxConstraints(
          maxWidth: context.screenSize.width * 0.75,
        ),
        child: Column(
          crossAxisAlignment:
              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            // Image attachment if present
            if (message.imageUrl != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  message.imageUrl!,
                  height: 180,
                  width: 240,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 180,
                    width: 240,
                    color: context.colors.vpLightGrey,
                    child: Icon(PhosphorIcons.imageSquare(), color: context.colors.vpIconColor),
                  ),
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return Container(
                      height: 180,
                      width: 240,
                      color: context.colors.vpLightGrey,
                      child: Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation(context.colors.vpSecondary),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const Gap(6),
            ],

            // Text Bubble (only show if content is not empty)
            if (message.content.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isMe
                      ? context.colors.vpSecondary
                      : context.colors.vpLightGrey,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  message.content,
                  style: context.regular14.copyWith(
                    color: isMe ? context.colors.vpWhite : context.colors.vpTextColor,
                  ),
                ),
              ),
            const Gap(4),

            // Time & Status Indicators
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  timeStr,
                  style: context.regular12.copyWith(
                    color: context.colors.vpMuteText,
                    fontSize: 10,
                  ),
                ),
                if (isMe) ...[
                  const Gap(4),
                  _buildStatusIcon(context, message.status),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIcon(BuildContext context, MessageStatus status) {
    switch (status) {
      case MessageStatus.sending:
        return SizedBox(
          width: 10,
          height: 10,
          child: CircularProgressIndicator(
            strokeWidth: 1,
            valueColor: AlwaysStoppedAnimation(context.colors.vpMuteText),
          ),
        );
      case MessageStatus.sent:
        return Icon(
          PhosphorIcons.check(),
          size: 14,
          color: context.colors.vpMuteText,
        );
      case MessageStatus.read:
        return Icon(
          PhosphorIcons.checks(),
          size: 14,
          color: context.colors.vpSecondary,
        );
    }
  }
}
