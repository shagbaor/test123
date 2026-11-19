import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/wallet/models/saved_payment_method.dart';
import 'package:vorapicks/features/wallet/models/wallet_state.dart';

abstract class WalletRepository {
  Future<ApiResponse<WalletState>> getWalletData();
  Future<ApiResponse<List<Transaction>>> getTransactions();
  Future<ApiResponse<List<SavedPaymentMethod>>> getSavedPaymentMethods();
  Future<ApiResponse<List<SavedPaymentMethod>>> setDefaultPaymentMethod(
    String id,
  );
  Future<ApiResponse<List<SavedPaymentMethod>>> removePaymentMethod(String id);
  Future<ApiResponse<List<SavedPaymentMethod>>> addPaymentMethod(
    SavedPaymentMethod method,
  );
}
