import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_shimmer.dart';
import 'package:vorapicks/features/messages/presentation/providers/chat_details_notifier.dart';
import 'package:vorapicks/features/messages/presentation/widgets/message_bubble.dart';

@RoutePage()
class ChatDetailsPage extends ConsumerStatefulWidget {
  const ChatDetailsPage({
    @PathParam('sessionId') required this.sessionId,
    super.key,
  });

  final String sessionId;

  @override
  ConsumerState<ChatDetailsPage> createState() => _ChatDetailsPageState();
}

class _ChatDetailsPageState extends ConsumerState<ChatDetailsPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    }
  }

  void _showImagePickerMock(BuildContext context, ChatDetailsNotifier notifier) {
    context.showBottomSheet(
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.vpWhite,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select Image (Mock)',
                  style: context.semiBold16.copyWith(
                    color: context.colors.vpTextColor,
                  ),
                ),
                const Gap(16),
                ListTile(
                  leading: Icon(
                    PhosphorIcons.image(),
                    color: context.colors.vpSecondary,
                  ),
                  title: Text(
                    'Send tomatoes image (Mock)',
                    style: context.medium16,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    notifier.sendImage(
                      'https://images.unsplash.com/photo-1595855759920-86582396756a?w=600&auto=format&fit=crop',
                    );
                    _scrollToBottom();
                  },
                ),
                ListTile(
                  leading: Icon(
                    PhosphorIcons.camera(),
                    color: context.colors.vpSecondary,
                  ),
                  title: Text(
                    'Cancel',
                    style: context.medium16.copyWith(
                      color: context.colors.vpRed,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chatDetailsProvider(widget.sessionId));
    final notifier = ref.read(chatDetailsProvider(widget.sessionId).notifier);

    // Auto-scroll to bottom when messages load or change
    ref.listen(chatDetailsProvider(widget.sessionId), (previous, next) {
      if (previous?.messages.length != next.messages.length) {
        _scrollToBottom();
      }
    });

    final session = state.session;
    final partnerName = session?.name ?? 'Chat';
    final isOnline = session?.isOnline ?? false;
    final avatarUrl = session?.avatarUrl ?? '';
    final messages = state.messages;

    return Scaffold(
      backgroundColor: context.colors.vpWhite,
      body: SafeArea(
        child: Column(
          children: [
            // Custom Header (instead of AppBar)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: context.colors.vpWhite,
                border: Border(
                  bottom: BorderSide(
                    color: context.colors.vpStroke,
                    width: 1.5,
                  ),
                ),
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => context.router.pop(),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: context.colors.vpLightGrey,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        PhosphorIcons.arrowLeft(),
                        color: context.colors.vpTextColor,
                        size: 20,
                      ),
                    ),
                  ),
                  const Gap(12),
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: context.colors.vpLightGrey,
                        backgroundImage: avatarUrl.isNotEmpty
                            ? NetworkImage(avatarUrl)
                            : null,
                        child: avatarUrl.isEmpty
                            ? Icon(PhosphorIcons.user(), color: context.colors.vpIconColor)
                            : null,
                      ),
                      if (isOnline)
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: context.colors.vpSecondary,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: context.colors.vpWhite,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const Gap(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          partnerName,
                          style: context.semiBold16.copyWith(
                            color: context.colors.vpTextColor,
                            fontSize: 16,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          isOnline ? 'Online' : 'Offline',
                          style: context.regular12.copyWith(
                            color: context.colors.vpMuteText,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: context.colors.vpLightGrey,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: Icon(
                          PhosphorIcons.videoCamera(),
                          color: context.colors.vpTextColor,
                          size: 20,
                        ),
                        onPressed: () {
                          // Visual placeholder
                        },
                      ),
                    ),
                  ),
                  const Gap(8),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: context.colors.vpLightGrey,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: Icon(
                          PhosphorIcons.phone(),
                          color: context.colors.vpTextColor,
                          size: 20,
                        ),
                        onPressed: () {
                          // Visual placeholder
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Messages list inline in the main widget tree
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                itemCount: state.isLoading && messages.isEmpty
                    ? 4
                    : messages.length + 1,
                itemBuilder: (context, index) {
                  if (state.isLoading && messages.isEmpty) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: AppShimmer(
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          width: 200,
                          height: 48,
                          decoration: BoxDecoration(
                            color: context.colors.vpWhite,
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    );
                  }

                  if (index == 0) {
                    return Center(
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 24),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: context.colors.vpLightGrey,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          'Today, Mar 26',
                          style: context.regular12.copyWith(
                            color: context.colors.vpMuteText,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  }

                  return MessageBubble(message: messages[index - 1]);
                },
              ),
            ),

            // Bottom Input bar
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: context.colors.vpGrey,
                border: Border(
                  top: BorderSide(
                    color: context.colors.vpStroke,
                    width: 1.5,
                  ),
                ),
              ),
              child: Row(
                children: [
                  // Attachment Icon
                  InkWell(
                    onTap: () => _showImagePickerMock(context, notifier),
                    borderRadius: BorderRadius.circular(20),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        PhosphorIcons.paperclip(),
                        color: context.colors.vpIconColor,
                      ),
                    ),
                  ),
                  const Gap(8),

                  // Input field
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: context.colors.vpWhite,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      child: TextField(
                        controller: _messageController,
                        style: context.regular14.copyWith(
                          color: context.colors.vpTextColor,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Type a message...',
                          hintStyle: context.regular14.copyWith(
                            color: context.colors.vpMuteText,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 12,
                          ),
                        ),
                        maxLines: null,
                        keyboardType: TextInputType.multiline,
                        textInputAction: TextInputAction.newline,
                        onSubmitted: (_) {
                          final text = _messageController.text;
                          if (text.trim().isNotEmpty) {
                            notifier.sendMessage(text);
                            _messageController.clear();
                            _scrollToBottom();
                          }
                        },
                      ),
                    ),
                  ),
                  const Gap(12),

                  // Microphone button
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: context.colors.vpLightGrey,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        PhosphorIcons.microphone(),
                        color: context.colors.vpIconColor,
                        size: 22,
                      ),
                    ),
                  ),
                  const Gap(12),

                  // Send button
                  InkWell(
                    onTap: () {
                      final text = _messageController.text;
                      if (text.trim().isNotEmpty) {
                        notifier.sendMessage(text);
                        _messageController.clear();
                        _scrollToBottom();
                      }
                    },
                    borderRadius: BorderRadius.circular(24),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: context.colors.vpSecondary,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          PhosphorIcons.paperPlaneRight(),
                          color: context.colors.vpWhite,
                          size: 18,
                        ),
                      ),
                    ),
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
