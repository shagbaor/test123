import 'package:flutter/foundation.dart';
import 'package:vorapicks/core/theme/color_tokens.dart';

enum SavedPaymentMethodType { visa, mastercard, bank }

@immutable
class SavedPaymentMethod {
  const SavedPaymentMethod({
    required this.id,
    required this.type,
    required this.name,
    required this.number,
    this.expiry,
    this.isDefault = false,
  });

  final String id;
  final SavedPaymentMethodType type;
  final String name;
  final String number;
  final String? expiry;
  final bool isDefault;

  SavedPaymentMethod copyWith({
    String? id,
    SavedPaymentMethodType? type,
    String? name,
    String? number,
    String? expiry,
    bool? isDefault,
  }) =>
      SavedPaymentMethod(
        id: id ?? this.id,
        type: type ?? this.type,
        name: name ?? this.name,
        number: number ?? this.number,
        expiry: expiry ?? this.expiry,
        isDefault: isDefault ?? this.isDefault,
      );
}

extension SavedPaymentMethodStyling on SavedPaymentMethod {
  String get brandName => switch (type) {
        SavedPaymentMethodType.visa => 'Visa',
        SavedPaymentMethodType.mastercard => 'Mastercard',
        SavedPaymentMethodType.bank => name,
      };

  AppColorToken get backgroundColorToken => switch (type) {
        SavedPaymentMethodType.visa => AppColorToken.walletVisaBg,
        SavedPaymentMethodType.mastercard => AppColorToken.walletMastercardBg,
        SavedPaymentMethodType.bank => AppColorToken.walletBankBgStart,
      };

  List<AppColorToken>? get gradientTokens => switch (type) {
        SavedPaymentMethodType.bank => const [
            AppColorToken.walletBankBgStart,
            AppColorToken.walletBankBgEnd,
          ],
        _ => null,
      };
}
