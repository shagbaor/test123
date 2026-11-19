import 'package:flutter/foundation.dart';
import 'package:vorapicks/core/models/money.dart';

@immutable
class PaymentAccount {
  const PaymentAccount({
    required this.id,
    required this.bankName,
    required this.accountNumber,
    required this.accountName,
    required this.amountToTransfer,
    this.bankCode,
  });

  final String id;
  final String bankName;
  final String accountNumber;
  final String accountName;
  final Money amountToTransfer;
  final String? bankCode;
}

@immutable
class EscrowBankOption {
  const EscrowBankOption({
    required this.id,
    required this.bankName,
    required this.account,
    this.bankColorValue = 0xFFFDBA74,
  });

  final String id;
  final String bankName;
  final PaymentAccount account;
  final int bankColorValue;
}
