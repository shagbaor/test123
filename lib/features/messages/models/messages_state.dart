import 'package:vorapicks/features/messages/models/chat_session.dart';

enum ChatFilter {
  all,
  sellers,
  drivers,
  support;

  String get displayName {
    switch (this) {
      case ChatFilter.all:
        return 'All';
      case ChatFilter.sellers:
        return 'Sellers';
      case ChatFilter.drivers:
        return 'Drivers';
      case ChatFilter.support:
        return 'Support';
    }
  }
}

class MessagesState {
  const MessagesState({
    this.isLoading = false,
    this.sessions = const [],
    this.error,
    this.filter = ChatFilter.all,
  });

  final bool isLoading;
  final List<ChatSession> sessions;
  final String? error;
  final ChatFilter filter;

  List<ChatSession> get filteredSessions {
    switch (filter) {
      case ChatFilter.all:
        return sessions;
      case ChatFilter.sellers:
        return sessions.where((s) => s.partnerRole == PartnerRole.seller).toList();
      case ChatFilter.drivers:
        return sessions.where((s) => s.partnerRole == PartnerRole.driver).toList();
      case ChatFilter.support:
        return sessions.where((s) => s.partnerRole == PartnerRole.admin).toList();
    }
  }

  MessagesState copyWith({
    bool? isLoading,
    List<ChatSession>? sessions,
    Object? error = _errorSentinel,
    ChatFilter? filter,
  }) {
    return MessagesState(
      isLoading: isLoading ?? this.isLoading,
      sessions: sessions ?? this.sessions,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
      filter: filter ?? this.filter,
    );
  }
}

const _errorSentinel = Object();
