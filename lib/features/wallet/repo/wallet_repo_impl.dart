import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/wallet/models/saved_payment_method.dart';
import 'package:vorapicks/features/wallet/models/wallet_state.dart';
import 'package:vorapicks/features/wallet/repo/wallet_repo.dart';

@LazySingleton(as: WalletRepository)
class WalletRepositoryImpl with BaseRepository implements WalletRepository {
  @override
  Future<ApiResponse<WalletState>> getWalletData() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 450));
      return const WalletState(
        balance: 20000,
        totalAdded: 80,
        totalSpent: 37.40,
        topUpCount: 3,
        orderCount: 2,
        splitHistoryCount: 7,
        transactions: [
          Transaction(
            id: '1',
            title: 'Wallet Top-up via Debit Card',
            date: 'Apr 5, 2026 · 10:22 AM',
            amount: 50,
            isCredit: true,
          ),
          Transaction(
            id: '2',
            title: 'Order #ORD-2026-0388 Payment',
            date: 'Mar 24, 2026 · 08:00 AM',
            amount: 15.10,
            isCredit: false,
          ),
          Transaction(
            id: '3',
            title: 'Refund for cancelled order',
            date: 'Mar 20, 2026 · 03:45 PM',
            amount: 8.50,
            isCredit: true,
          ),
          Transaction(
            id: '4',
            title: 'Order #ORD-2026-0375 Payment',
            date: 'Mar 15, 2026 · 11:10 AM',
            amount: 22.30,
            isCredit: false,
          ),
          Transaction(
            id: '5',
            title: 'Wallet Top-up via Bank Transfer',
            date: 'Mar 10, 2026 · 02:30 PM',
            amount: 30,
            isCredit: true,
          ),
        ],
      );
    });
  }

  @override
  Future<ApiResponse<List<Transaction>>> getTransactions() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      return const [
        Transaction(
          id: '1',
          title: 'Wallet Top-up via Debit Card',
          date: 'Apr 5, 2026 · 10:22 AM',
          amount: 50,
          isCredit: true,
        ),
        Transaction(
          id: '2',
          title: 'Order #ORD-2026-0388 Payment',
          date: 'Mar 24, 2026 · 08:00 AM',
          amount: 15.10,
          isCredit: false,
        ),
        Transaction(
          id: '3',
          title: 'Refund for cancelled order',
          date: 'Mar 20, 2026 · 03:45 PM',
          amount: 8.50,
          isCredit: true,
        ),
        Transaction(
          id: '4',
          title: 'Order #ORD-2026-0375 Payment',
          date: 'Mar 15, 2026 · 11:10 AM',
          amount: 22.30,
          isCredit: false,
        ),
        Transaction(
          id: '5',
          title: 'Wallet Top-up via Bank Transfer',
          date: 'Mar 10, 2026 · 02:30 PM',
          amount: 30,
          isCredit: true,
        ),
      ];
    });
  }

  final List<SavedPaymentMethod> _mockMethods = [
    const SavedPaymentMethod(
      id: 'card_1',
      type: SavedPaymentMethodType.visa,
      name: 'Adaeze Okonkwo',
      number: '•••• •••• 4521',
      expiry: 'Expires 09/27',
      isDefault: true,
    ),
    const SavedPaymentMethod(
      id: 'card_2',
      type: SavedPaymentMethodType.mastercard,
      name: 'Adaeze Okonkwo',
      number: '•••• •••• 8843',
      expiry: 'Expires 03/26',
    ),
    const SavedPaymentMethod(
      id: 'bank_3',
      type: SavedPaymentMethodType.bank,
      name: 'Zenith Bank',
      number: '2089 **** 4411',
    ),
  ];

  @override
  Future<ApiResponse<List<SavedPaymentMethod>>> getSavedPaymentMethods() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      return List.unmodifiable(_mockMethods);
    });
  }

  @override
  Future<ApiResponse<List<SavedPaymentMethod>>> setDefaultPaymentMethod(
    String id,
  ) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 200));
      for (var i = 0; i < _mockMethods.length; i++) {
        _mockMethods[i] = _mockMethods[i].copyWith(
          isDefault: _mockMethods[i].id == id,
        );
      }
      return List.unmodifiable(_mockMethods);
    });
  }

  @override
  Future<ApiResponse<List<SavedPaymentMethod>>> removePaymentMethod(
    String id,
  ) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 200));
      final wasDefault = _mockMethods.any((m) => m.id == id && m.isDefault);
      _mockMethods.removeWhere((m) => m.id == id);
      if (wasDefault && _mockMethods.isNotEmpty) {
        _mockMethods[0] = _mockMethods[0].copyWith(isDefault: true);
      }
      return List.unmodifiable(_mockMethods);
    });
  }

  @override
  Future<ApiResponse<List<SavedPaymentMethod>>> addPaymentMethod(
    SavedPaymentMethod method,
  ) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      _mockMethods.add(method);
      return List.unmodifiable(_mockMethods);
    });
  }
}
