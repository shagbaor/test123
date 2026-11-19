enum PartnerRole {
  seller,
  buyer,
  driver,
  admin
  ;

  String get displayName {
    switch (this) {
      case PartnerRole.seller:
        return 'Seller';
      case PartnerRole.buyer:
        return 'Buyer';
      case PartnerRole.driver:
        return 'Driver';
      case PartnerRole.admin:
        return 'Admin';
    }
  }
}

class ChatSession {
  const ChatSession({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.partnerRole,
    required this.isOnline,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.unreadCount,
    this.participantId,
  });

  final String id;
  final String? participantId;
  final String name;
  final String avatarUrl;
  final PartnerRole partnerRole;
  final bool isOnline;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;

  ChatSession copyWith({
    String? id,
    String? participantId,
    String? name,
    String? avatarUrl,
    PartnerRole? partnerRole,
    bool? isOnline,
    String? lastMessage,
    DateTime? lastMessageTime,
    int? unreadCount,
  }) {
    return ChatSession(
      id: id ?? this.id,
      participantId: participantId ?? this.participantId,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      partnerRole: partnerRole ?? this.partnerRole,
      isOnline: isOnline ?? this.isOnline,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChatSession &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          participantId == other.participantId &&
          name == other.name &&
          avatarUrl == other.avatarUrl &&
          partnerRole == other.partnerRole &&
          isOnline == other.isOnline &&
          lastMessage == other.lastMessage &&
          lastMessageTime == other.lastMessageTime &&
          unreadCount == other.unreadCount;

  @override
  int get hashCode =>
      id.hashCode ^
      participantId.hashCode ^
      name.hashCode ^
      avatarUrl.hashCode ^
      partnerRole.hashCode ^
      isOnline.hashCode ^
      lastMessage.hashCode ^
      lastMessageTime.hashCode ^
      unreadCount.hashCode;
}
