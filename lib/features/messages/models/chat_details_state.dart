import 'package:vorapicks/features/messages/models/chat_message.dart';
import 'package:vorapicks/features/messages/models/chat_session.dart';

class ChatDetailsState {
  const ChatDetailsState({
    this.isLoading = false,
    this.messages = const [],
    this.error,
    this.session,
  });

  final bool isLoading;
  final List<ChatMessage> messages;
  final String? error;
  final ChatSession? session;

  ChatDetailsState copyWith({
    bool? isLoading,
    List<ChatMessage>? messages,
    Object? error = _errorSentinel,
    ChatSession? session,
  }) {
    return ChatDetailsState(
      isLoading: isLoading ?? this.isLoading,
      messages: messages ?? this.messages,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
      session: session ?? this.session,
    );
  }
}

const _errorSentinel = Object();
