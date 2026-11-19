import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/messages/models/chat_message.dart';
import 'package:vorapicks/features/messages/models/chat_session.dart';

abstract class MessagesRepository {
  Stream<MessageEvent> get messageStream;
  Future<ApiResponse<List<ChatSession>>> getChatSessions();
  Future<ApiResponse<ChatSession>> ensureChatSession({
    required String participantId,
    required String name,
    required PartnerRole partnerRole,
    String avatarUrl,
  });
  Future<ApiResponse<List<ChatMessage>>> getMessages(String sessionId);
  Future<ApiResponse<ChatMessage>> sendMessage(String sessionId, String text);
  Future<ApiResponse<ChatMessage>> sendImage(
    String sessionId,
    String imagePath,
  );
  Future<ApiResponse<ChatMessage>> saveMessage(
    String sessionId,
    ChatMessage message,
  );
  Future<ApiResponse<void>> resetUnreadCount(String sessionId);
}
