enum MessageStatus {
  sending,
  sent,
  read,
}

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.content,
    required this.timestamp, required this.status, required this.isMe, this.imageUrl,
  });

  final String id;
  final String senderId;
  final String content;
  final String? imageUrl;
  final DateTime timestamp;
  final MessageStatus status;
  final bool isMe;

  ChatMessage copyWith({
    String? id,
    String? senderId,
    String? content,
    String? imageUrl,
    DateTime? timestamp,
    MessageStatus? status,
    bool? isMe,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      content: content ?? this.content,
      imageUrl: imageUrl ?? this.imageUrl,
      timestamp: timestamp ?? this.timestamp,
      status: status ?? this.status,
      isMe: isMe ?? this.isMe,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChatMessage &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          senderId == other.senderId &&
          content == other.content &&
          imageUrl == other.imageUrl &&
          timestamp == other.timestamp &&
          status == other.status &&
          isMe == other.isMe;

  @override
  int get hashCode =>
      id.hashCode ^
      senderId.hashCode ^
      content.hashCode ^
      imageUrl.hashCode ^
      timestamp.hashCode ^
      status.hashCode ^
      isMe.hashCode;
}

class MessageEvent {
  const MessageEvent(this.sessionId, this.message);

  final String sessionId;
  final ChatMessage message;
}
