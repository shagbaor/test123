class SuggestionItem {
  const SuggestionItem({
    required this.id,
    required this.title,
    required this.price,
    required this.unit,
    required this.note,
    this.imageAsset,
  });

  final String id;
  final String title;
  final String price;
  final String unit;
  final String note;
  final String? imageAsset;
}

class PersonalRequestItem {
  const PersonalRequestItem({
    required this.id,
    required this.customerName,
    required this.timeAgo,
    required this.status,
    required this.description,
    required this.budget,
    required this.deadline,
    this.phoneNumber = '+234 803 456 7890',
    this.suggestions = const [],
    this.customerAvatar,
  });

  final String id;
  final String customerName;
  final String timeAgo;
  final String status;
  final String description;
  final String budget;
  final String deadline;
  final String phoneNumber;
  final List<SuggestionItem> suggestions;
  final String? customerAvatar;

  int get suggestionsCount => suggestions.length;

  PersonalRequestItem copyWith({
    String? id,
    String? customerName,
    String? timeAgo,
    String? status,
    String? description,
    String? budget,
    String? deadline,
    String? phoneNumber,
    List<SuggestionItem>? suggestions,
    String? customerAvatar,
  }) {
    return PersonalRequestItem(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      timeAgo: timeAgo ?? this.timeAgo,
      status: status ?? this.status,
      description: description ?? this.description,
      budget: budget ?? this.budget,
      deadline: deadline ?? this.deadline,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      suggestions: suggestions ?? this.suggestions,
      customerAvatar: customerAvatar ?? this.customerAvatar,
    );
  }
}

class PersonalRequestsState {
  const PersonalRequestsState({
    this.requests = const [],
    this.filter = 'all',
    this.isLoading = false,
    this.error,
  });

  final List<PersonalRequestItem> requests;
  final String filter;
  final bool isLoading;
  final String? error;

  List<PersonalRequestItem> get filteredRequests {
    if (filter == 'all') return requests;
    return requests.where((r) => r.status.toLowerCase() == filter.toLowerCase()).toList();
  }

  PersonalRequestsState copyWith({
    List<PersonalRequestItem>? requests,
    String? filter,
    bool? isLoading,
    Object? error = _sentinel,
  }) {
    return PersonalRequestsState(
      requests: requests ?? this.requests,
      filter: filter ?? this.filter,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error as String?,
    );
  }
}

const _sentinel = Object();
