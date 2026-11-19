import 'dart:async';
import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/messages/models/chat_message.dart';
import 'package:vorapicks/features/messages/models/chat_session.dart';
import 'package:vorapicks/features/messages/repo/messages_repo.dart';

@LazySingleton(as: MessagesRepository)
class MessagesRepositoryImpl with BaseRepository implements MessagesRepository {
  MessagesRepositoryImpl() {
    _initMockData();
  }
  // In-memory messages store to simulate persistence during session
  final Map<String, List<ChatMessage>> _messagesStore = {};
  final Map<String, int> _unreadCounts = {};
  final Map<String, ChatSession> _sessionStore = {};
  final StreamController<MessageEvent> _messageStreamController =
      StreamController<MessageEvent>.broadcast();

  @override
  Stream<MessageEvent> get messageStream => _messageStreamController.stream;

  void _initMockData() {
    _unreadCounts['session_green_valley_farm'] = 2;
    _unreadCounts['session_emeka_driver'] = 2;
    _unreadCounts['session_vorapick_support'] = 2;
    _messagesStore['session_green_valley_farm'] = [
      ChatMessage(
        id: 'msg_1',
        senderId: 'partner',
        content:
            'Hello! Thank you for your order. I want to confirm the tomatoes you ordered 2kg of the Roma variety, correct?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        status: MessageStatus.read,
        isMe: false,
      ),
      ChatMessage(
        id: 'msg_2',
        senderId: 'me',
        content:
            "Yes that's correct! Roma tomatoes, 2kg. Are they freshly picked today?",
        timestamp: DateTime.now().subtract(const Duration(minutes: 27)),
        status: MessageStatus.read,
        isMe: true,
      ),
      ChatMessage(
        id: 'msg_3',
        senderId: 'partner',
        content: 'Your order has been freshly packed and ready! 🌿',
        // In the screenshot, this received message is accompanied by an image above it.
        // We'll simulate that by passing an image URL.
        imageUrl:
            'https://images.unsplash.com/photo-1595855759920-86582396756a?w=600&auto=format&fit=crop',
        timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
        status: MessageStatus.read,
        isMe: false,
      ),
    ];

    _messagesStore['session_emeka_driver'] = [
      ChatMessage(
        id: 'msg_emeka_1',
        senderId: 'partner',
        content:
            "Hello, I have picked up your order and I'm heading to your location now.",
        timestamp: DateTime.now().subtract(const Duration(minutes: 20)),
        status: MessageStatus.read,
        isMe: false,
      ),
      ChatMessage(
        id: 'msg_emeka_2',
        senderId: 'me',
        content: 'Awesome! Please let me know when you arrive.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 18)),
        status: MessageStatus.read,
        isMe: true,
      ),
      ChatMessage(
        id: 'msg_emeka_3',
        senderId: 'partner',
        content: "I'm 10 minutes away from your location.",
        timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
        status: MessageStatus.read,
        isMe: false,
      ),
    ];

    _messagesStore['session_vorapick_support'] = [
      ChatMessage(
        id: 'msg_support_1',
        senderId: 'me',
        content:
            'Hi, I need help with my refund for order #1024. The item was damaged.',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        status: MessageStatus.read,
        isMe: true,
      ),
      ChatMessage(
        id: 'msg_support_2',
        senderId: 'partner',
        content: 'Your dispute has been reviewed. Refund issued.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
        status: MessageStatus.read,
        isMe: false,
      ),
    ];
  }

  @override
  Future<ApiResponse<List<ChatSession>>> getChatSessions() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 600));

      final sessions = [
        ChatSession(
          id: 'session_green_valley_farm',
          participantId: 'seller_green_valley_farm',
          name: 'Green Valley Farm',
          avatarUrl:
              'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
          partnerRole: PartnerRole.seller,
          isOnline: true,
          lastMessage:
              _messagesStore['session_green_valley_farm']?.last.content ?? '',
          lastMessageTime:
              _messagesStore['session_green_valley_farm']?.last.timestamp ??
              DateTime.now(),
          unreadCount: _unreadCounts['session_green_valley_farm'] ?? 0,
        ),
        ChatSession(
          id: 'session_emeka_driver',
          participantId: 'driver_emeka',
          name: 'Emeka Driver',
          avatarUrl:
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
          partnerRole: PartnerRole.driver,
          isOnline: false,
          lastMessage:
              _messagesStore['session_emeka_driver']?.last.content ?? '',
          lastMessageTime:
              _messagesStore['session_emeka_driver']?.last.timestamp ??
              DateTime.now(),
          unreadCount: _unreadCounts['session_emeka_driver'] ?? 0,
        ),
        ChatSession(
          id: 'session_vorapick_support',
          participantId: 'vorapick_support',
          name: 'Vorapick Support',
          avatarUrl:
              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150',
          partnerRole: PartnerRole.admin,
          isOnline: false,
          lastMessage:
              _messagesStore['session_vorapick_support']?.last.content ?? '',
          lastMessageTime:
              _messagesStore['session_vorapick_support']?.last.timestamp ??
              DateTime.now(),
          unreadCount: _unreadCounts['session_vorapick_support'] ?? 0,
        ),
      ];
      final dynamicSessions = _sessionStore.values.where(
        (session) => !sessions.any((item) => item.id == session.id),
      );
      final allSessions = [...sessions, ...dynamicSessions];
      _sessionStore
        ..clear()
        ..addEntries(
          allSessions.map((session) => MapEntry(session.id, session)),
        );

      return allSessions;
    });
  }

  @override
  Future<ApiResponse<ChatSession>> ensureChatSession({
    required String participantId,
    required String name,
    required PartnerRole partnerRole,
    String avatarUrl = '',
  }) {
    return guard(() async {
      final existing = _sessionStore.values
          .where(
            (session) => session.participantId == participantId,
          )
          .firstOrNull;
      if (existing != null) return existing;

      final sessionId = 'session_$participantId';
      final session = ChatSession(
        id: sessionId,
        participantId: participantId,
        name: name,
        avatarUrl: avatarUrl,
        partnerRole: partnerRole,
        isOnline: false,
        lastMessage: '',
        lastMessageTime: DateTime.now(),
        unreadCount: 0,
      );
      _sessionStore[sessionId] = session;
      _messagesStore.putIfAbsent(sessionId, () => []);
      _unreadCounts.putIfAbsent(sessionId, () => 0);
      return session;
    });
  }

  @override
  Future<ApiResponse<List<ChatMessage>>> getMessages(String sessionId) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      return _messagesStore[sessionId] ?? const [];
    });
  }

  @override
  Future<ApiResponse<ChatMessage>> sendMessage(String sessionId, String text) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      final newMsg = ChatMessage(
        id: 'msg_sent_${DateTime.now().millisecondsSinceEpoch}',
        senderId: 'me',
        content: text,
        timestamp: DateTime.now(),
        status: MessageStatus.sent,
        isMe: true,
      );

      final currentMessages = _messagesStore[sessionId] ?? [];
      _messagesStore[sessionId] = [...currentMessages, newMsg];

      _messageStreamController.add(MessageEvent(sessionId, newMsg));
      _schedulePartnerResponse(sessionId, newMsg.id, text);

      return newMsg;
    });
  }

  @override
  Future<ApiResponse<ChatMessage>> sendImage(
    String sessionId,
    String imagePath,
  ) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 800));
      final newMsg = ChatMessage(
        id: 'msg_sent_${DateTime.now().millisecondsSinceEpoch}',
        senderId: 'me',
        content: '',
        imageUrl: imagePath,
        timestamp: DateTime.now(),
        status: MessageStatus.sent,
        isMe: true,
      );

      final currentMessages = _messagesStore[sessionId] ?? [];
      _messagesStore[sessionId] = [...currentMessages, newMsg];

      _messageStreamController.add(MessageEvent(sessionId, newMsg));
      _schedulePartnerResponse(sessionId, newMsg.id, '[Image]');

      return newMsg;
    });
  }

  @override
  Future<ApiResponse<ChatMessage>> saveMessage(
    String sessionId,
    ChatMessage message,
  ) {
    return guard(() async {
      final currentMessages = _messagesStore[sessionId] ?? [];
      final index = currentMessages.indexWhere((m) => m.id == message.id);
      ChatMessage? savedMsg;
      if (index != -1) {
        final updated = List<ChatMessage>.from(currentMessages);
        updated[index] = message;
        _messagesStore[sessionId] = updated;
        savedMsg = message;
      } else {
        _messagesStore[sessionId] = [...currentMessages, message];
        if (!message.isMe) {
          _unreadCounts[sessionId] = (_unreadCounts[sessionId] ?? 0) + 1;
        }
        savedMsg = message;
      }

      _messageStreamController.add(MessageEvent(sessionId, savedMsg));
      return savedMsg;
    });
  }

  @override
  Future<ApiResponse<void>> resetUnreadCount(String sessionId) {
    return guard(() async {
      _unreadCounts[sessionId] = 0;
    });
  }

  void _schedulePartnerResponse(
    String sessionId,
    String sentMsgId,
    String promptText,
  ) {
    Timer(const Duration(milliseconds: 1500), () async {
      // 1. Mark sent message as READ in the store
      final currentMessages = _messagesStore[sessionId] ?? [];
      final index = currentMessages.indexWhere((m) => m.id == sentMsgId);
      ChatMessage? updatedMsg;
      if (index != -1) {
        updatedMsg = currentMessages[index].copyWith(
          status: MessageStatus.read,
        );
        final updatedList = List<ChatMessage>.from(currentMessages);
        updatedList[index] = updatedMsg;
        _messagesStore[sessionId] = updatedList;
      }

      // 2. Generate and add reply
      final replyContent = _getMockReply(sessionId, promptText);
      final replyMsg = ChatMessage(
        id: 'reply_${DateTime.now().millisecondsSinceEpoch}',
        senderId: 'partner',
        content: replyContent,
        timestamp: DateTime.now(),
        status: MessageStatus.read,
        isMe: false,
      );

      final updatedListWithReply = _messagesStore[sessionId] ?? [];
      _messagesStore[sessionId] = [...updatedListWithReply, replyMsg];
      _unreadCounts[sessionId] = (_unreadCounts[sessionId] ?? 0) + 1;

      // 3. Emit updates to the stream
      if (updatedMsg != null) {
        _messageStreamController.add(MessageEvent(sessionId, updatedMsg));
      }
      _messageStreamController.add(MessageEvent(sessionId, replyMsg));
    });
  }

  String _getMockReply(String sessionId, String prompt) {
    final lowerPrompt = prompt.toLowerCase();

    if (sessionId == 'session_green_valley_farm') {
      if (lowerPrompt.contains('today') || lowerPrompt.contains('fresh')) {
        return 'Yes! They were harvested at 5:00 AM this morning. Straight from the vine to your bag! 🍅';
      }
      if (lowerPrompt.contains('[image]')) {
        return 'Oh wow! Yes, those are exactly the premium tomatoes we packed for you.';
      }
      return 'We want to make sure you get the best quality. Please let us know if there is anything else!';
    } else if (sessionId == 'session_emeka_driver') {
      if (lowerPrompt.contains('arrive') || lowerPrompt.contains('where')) {
        return 'I am just turning onto your street now. I will be outside your door in 2 minutes!';
      }
      return 'Driving carefully, will reach you shortly. 🛵';
    } else if (sessionId == 'session_vorapick_support') {
      return 'Thank you for providing the details. I have successfully processed your refund. It should reflect in your account in 3-5 business days.';
    }

    return 'Thanks for your message! We will get back to you shortly.';
  }
}
