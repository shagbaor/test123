import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/features/messages/models/chat_details_state.dart';
import 'package:vorapicks/features/messages/models/chat_message.dart';
import 'package:vorapicks/features/messages/models/chat_session.dart';
import 'package:vorapicks/features/messages/presentation/providers/messages_notifier.dart';
import 'package:vorapicks/features/messages/repo/messages_repo.dart';

final StateNotifierProviderFamily<ChatDetailsNotifier, ChatDetailsState, String>
    chatDetailsProvider = StateNotifierProvider.family<
        ChatDetailsNotifier,
        ChatDetailsState,
        String>((ref, sessionId) {
  // Retrieve the session info from the messages list provider to display in the header
  final messagesState = ref.read(messagesProvider);
  final session = messagesState.sessions.firstWhere(
    (s) => s.id == sessionId,
    orElse: () => ChatSession(
      id: sessionId,
      name: 'Chat Partner',
      avatarUrl: '',
      partnerRole: PartnerRole.seller,
      isOnline: true,
      lastMessage: '',
      lastMessageTime: DateTime.now(),
      unreadCount: 0,
    ),
  );

  return ChatDetailsNotifier(
    locator<MessagesRepository>(),
    ref,
    sessionId,
    session,
  );
});

class ChatDetailsNotifier extends StateNotifier<ChatDetailsState> {
  ChatDetailsNotifier(
    this._repo,
    this.ref,
    this.sessionId,
    ChatSession session,
  ) : super(ChatDetailsState(session: session)) {
    Future.microtask(() {
      if (mounted) {
        ref.read(messagesProvider.notifier).resetUnreadCount(sessionId);
      }
    });
    loadMessages();
    
    _messageSubscription = _repo.messageStream.listen((event) {
      if (event.sessionId == sessionId) {
        final index = state.messages.indexWhere((m) => m.id == event.message.id);
        if (index != -1) {
          final updated = List<ChatMessage>.from(state.messages);
          updated[index] = event.message;
          state = state.copyWith(messages: updated);
        } else {
          state = state.copyWith(messages: [...state.messages, event.message]);
          Future.microtask(() {
            if (mounted) {
              ref.read(messagesProvider.notifier).resetUnreadCount(sessionId);
            }
          });
        }
      }
    });
  }

  final MessagesRepository _repo;
  final Ref ref;
  final String sessionId;
  StreamSubscription<MessageEvent>? _messageSubscription;

  @override
  void dispose() {
    _messageSubscription?.cancel();
    super.dispose();
  }

  Future<void> loadMessages() async {
    if (state.messages.isNotEmpty) {
      Future.microtask(() {
        if (mounted) {
          ref.read(messagesProvider.notifier).resetUnreadCount(sessionId);
        }
      });
      return;
    }
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getMessages(sessionId);
    state = state.copyWith(
      isLoading: false,
      messages: result.data ?? const [],
      error: result.error?.message,
    );
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final tempId = 'temp_msg_${DateTime.now().millisecondsSinceEpoch}';
    final localMsg = ChatMessage(
      id: tempId,
      senderId: 'me',
      content: text,
      timestamp: DateTime.now(),
      status: MessageStatus.sending,
      isMe: true,
    );

    state = state.copyWith(messages: [...state.messages, localMsg]);

    final result = await _repo.sendMessage(sessionId, text);

    if (result.success && result.data != null) {
      final finalMsg = result.data!;
      state = state.copyWith(
        messages: state.messages.map((m) {
          if (m.id == tempId) {
            return finalMsg;
          }
          return m;
        }).toList(),
      );
    } else {
      state = state.copyWith(
        error: result.error?.message ?? 'Failed to send message',
        messages: state.messages.where((m) => m.id != tempId).toList(),
      );
    }
  }

  Future<void> sendImage(String localPath) async {
    final tempId = 'temp_img_${DateTime.now().millisecondsSinceEpoch}';
    final localMsg = ChatMessage(
      id: tempId,
      senderId: 'me',
      content: '',
      imageUrl: localPath,
      timestamp: DateTime.now(),
      status: MessageStatus.sending,
      isMe: true,
    );

    state = state.copyWith(messages: [...state.messages, localMsg]);

    final result = await _repo.sendImage(sessionId, localPath);

    if (result.success && result.data != null) {
      final finalMsg = result.data!;
      state = state.copyWith(
        messages: state.messages.map((m) {
          if (m.id == tempId) {
            return finalMsg;
          }
          return m;
        }).toList(),
      );
    } else {
      state = state.copyWith(
        error: result.error?.message ?? 'Failed to send image',
        messages: state.messages.where((m) => m.id != tempId).toList(),
      );
    }
  }
}
