import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/features/orders/models/personal_requests_state.dart';
import 'package:vorapicks/gen/assets.gen.dart';

final AutoDisposeStateNotifierProvider<
  PersonalRequestsNotifier,
  PersonalRequestsState
> personalRequestsProvider = StateNotifierProvider.autoDispose<
  PersonalRequestsNotifier,
  PersonalRequestsState
>((ref) {
  return PersonalRequestsNotifier();
});

class PersonalRequestsNotifier extends StateNotifier<PersonalRequestsState> {
  PersonalRequestsNotifier() : super(const PersonalRequestsState()) {
    _initMockRequests();
  }

  void _initMockRequests() {
    final mockItems = [
      PersonalRequestItem(
        id: '1',
        customerName: 'Fatima Aliyu',
        timeAgo: '2 hours ago',
        status: 'Sent to Buyer',
        phoneNumber: '+234 803 456 7890',
        description:
            'Looking for ingredients for jollof rice and soup. Need tomatoes, peppers, onions, fresh fish if available, and spices. Budget is flexible for quality items.',
        budget: r'$30',
        deadline: 'Tomorrow morning',
        customerAvatar: Assets.images.avatar.path,
        suggestions: [
          SuggestionItem(
            id: 's1',
            title: 'Red Onions (2kg)',
            price: r'$3.00',
            unit: 'bag',
            note: 'Large and firm',
            imageAsset: Assets.images.fromFarm.path,
          ),
        ],
      ),
      PersonalRequestItem(
        id: '2',
        customerName: 'Amaka Osei',
        timeAgo: '30 mins ago',
        status: 'Pending',
        phoneNumber: '+234 802 111 2233',
        description:
            'I need a variety of fresh vegetables for a party of 20 people this weekend. Looking for tomatoes, peppers, onions, carrots.',
        budget: r'$45',
        deadline: 'Today by 4 PM',
        customerAvatar: Assets.images.avatar.path,
        suggestions: [],
      ),
      PersonalRequestItem(
        id: '3',
        customerName: 'Ngozi Eze',
        timeAgo: 'Yesterday',
        status: 'Approved',
        phoneNumber: '+234 815 999 8877',
        description:
            'Weekly grocery run - need leafy greens, roots and tubers. Interested in anything seasonal and fresh from the farm.',
        budget: r'$20',
        deadline: 'Friday before noon',
        customerAvatar: Assets.images.avatar.path,
        suggestions: [
          SuggestionItem(
            id: 's2',
            title: 'Fresh Tomatoes (3kg)',
            price: r'$5.00',
            unit: 'crate',
            note: 'Freshly harvested',
            imageAsset: Assets.images.tomato1.path,
          ),
          SuggestionItem(
            id: 's3',
            title: 'Spinach Bundle',
            price: r'$2.50',
            unit: 'bundle',
            note: 'Organic green leaves',
            imageAsset: Assets.images.tomato2.path,
          ),
        ],
      ),
    ];

    state = state.copyWith(requests: mockItems);
  }

  void setFilter(String filter) {
    state = state.copyWith(filter: filter);
  }

  void addSuggestionToRequest(
    String requestId, {
    required String title,
    required String price,
    required String unit,
    required String note,
  }) {
    final newSuggestion = SuggestionItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      price: price,
      unit: unit,
      note: note,
      imageAsset: Assets.images.fromFarm.path,
    );

    state = state.copyWith(
      requests: state.requests.map((r) {
        if (r.id == requestId) {
          return r.copyWith(
            status: 'Sent to Buyer',
            suggestions: [...r.suggestions, newSuggestion],
          );
        }
        return r;
      }).toList(),
    );
  }

  void removeSuggestionFromRequest(String requestId, String suggestionId) {
    state = state.copyWith(
      requests: state.requests.map((r) {
        if (r.id == requestId) {
          final updatedList = r.suggestions.where((s) => s.id != suggestionId).toList();
          return r.copyWith(
            suggestions: updatedList,
            status: updatedList.isEmpty ? 'Pending' : r.status,
          );
        }
        return r;
      }).toList(),
    );
  }
}
