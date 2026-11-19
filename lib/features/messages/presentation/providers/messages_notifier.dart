import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/messages/models/chat_message.dart';
import 'package:vorapicks/features/messages/models/chat_session.dart';
import 'package:vorapicks/features/messages/models/messages_state.dart';
import 'package:vorapicks/features/messages/repo/messages_repo.dart';

final messagesProvider = StateNotifierProvider<MessagesNotifier, MessagesState>(
  (ref) {
    ref.watch(appAuthStateProvider.select((value) => value.status));
    return MessagesNotifier(locator<MessagesRepository>(), ref);
  },
);

final ProviderFamily<ChatSession, String> chatSessionProvider =
    Provider.family<ChatSession, String>((ref, sessionId) {
      final state = ref.watch(messagesProvider);
      return state.sessions.firstWhere(
        (s) => s.id == sessionId,
        orElse: () => ChatSession(
          id: sessionId,
          name: '',
          avatarUrl: '',
          partnerRole: PartnerRole.seller,
          isOnline: false,
          lastMessage: '',
          lastMessageTime: DateTime.now(),
          unreadCount: 0,
        ),
      );
    });

class MessagesNotifier extends AuthBoundNotifier<MessagesState> {
  MessagesNotifier(this._repo, Ref ref) : super(ref, const MessagesState()) {
    initialize();
    _messageSubscription = _repo.messageStream.listen((event) {
      updateSessionLastMessage(event.sessionId, event.message);
    });
  }

  final MessagesRepository _repo;
  StreamSubscription<MessageEvent>? _messageSubscription;

  @override
  void dispose() {
    _messageSubscription?.cancel();
    super.dispose();
  }

  @override
  Future<void> onAuthenticated() async {
    await refresh();
  }

  void setFilter(ChatFilter filter) {
    state = state.copyWith(filter: filter);
  }

  Future<ChatSession?> ensureChatSession({
    required String participantId,
    required String name,
    required PartnerRole partnerRole,
    String avatarUrl = '',
  }) async {
    ChatSession? session;
    for (final candidate in state.sessions) {
      if (candidate.participantId == participantId) {
        session = candidate;
        break;
      }
    }

    if (session == null) {
      final sessionsResult = await _repo.getChatSessions();
      if (sessionsResult.success) {
        final sessions = sessionsResult.data ?? const <ChatSession>[];
        state = state.copyWith(sessions: sessions, error: null);
        for (final candidate in sessions) {
          if (candidate.participantId == participantId) {
            session = candidate;
            break;
          }
        }
      }
    }

    if (session != null) return session;

    final result = await _repo.ensureChatSession(
      participantId: participantId,
      name: name,
      partnerRole: partnerRole,
      avatarUrl: avatarUrl,
    );
    if (!result.success || result.data == null) return null;

    state = state.copyWith(sessions: [...state.sessions, result.data!]);
    return result.data;
  }

  void updateSessionLastMessage(String sessionId, ChatMessage message) {
    state = state.copyWith(
      sessions: state.sessions.map((session) {
        if (session.id == sessionId) {
          final isImage = message.imageUrl != null && message.content.isEmpty;
          return session.copyWith(
            lastMessage: isImage ? '[Image]' : message.content,
            lastMessageTime: message.timestamp,
            unreadCount: message.isMe
                ? session.unreadCount
                : session.unreadCount + 1,
          );
        }
        return session;
      }).toList(),
    );
  }

  void resetUnreadCount(String sessionId) {
    _repo.resetUnreadCount(sessionId);
    state = state.copyWith(
      sessions: state.sessions.map((session) {
        if (session.id == sessionId) {
          return session.copyWith(unreadCount: 0);
        }
        return session;
      }).toList(),
    );
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getChatSessions();
    state = state.copyWith(
      isLoading: false,
      sessions: result.data ?? const [],
      error: result.error?.message,
    );
  }
}
