import 'package:vorapicks/features/wallet/models/wallet_state.dart';

class WalletDto {
  const WalletDto({
    required this.balance,
    required this.totalAdded,
    required this.totalSpent,
    required this.topUpCount,
    required this.orderCount,
    required this.splitHistoryCount,
    required this.transactions,
  });

  factory WalletDto.fromJson(Map<String, dynamic> json) {
    return WalletDto(
      balance: (json['balance'] as num).toDouble(),
      totalAdded: (json['totalAdded'] as num).toDouble(),
      totalSpent: (json['totalSpent'] as num).toDouble(),
      topUpCount: json['topUpCount'] as int,
      orderCount: json['orderCount'] as int,
      splitHistoryCount: json['splitHistoryCount'] as int,
      transactions: (json['transactions'] as List<dynamic>)
          .map((e) => TransactionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  final double balance;
  final double totalAdded;
  final double totalSpent;
  final int topUpCount;
  final int orderCount;
  final int splitHistoryCount;
  final List<TransactionDto> transactions;

  Map<String, dynamic> toJson() {
    return {
      'balance': balance,
      'totalAdded': totalAdded,
      'totalSpent': totalSpent,
      'topUpCount': topUpCount,
      'orderCount': orderCount,
      'splitHistoryCount': splitHistoryCount,
      'transactions': transactions.map((e) => e.toJson()).toList(),
    };
  }

  WalletState toDomain() {
    return WalletState(
      balance: balance,
      totalAdded: totalAdded,
      totalSpent: totalSpent,
      topUpCount: topUpCount,
      orderCount: orderCount,
      splitHistoryCount: splitHistoryCount,
      transactions: transactions.map((e) => e.toDomain()).toList(),
    );
  }
}

class TransactionDto {
  const TransactionDto({
    required this.id,
    required this.title,
    required this.date,
    required this.amount,
    required this.isCredit,
  });

  factory TransactionDto.fromJson(Map<String, dynamic> json) {
    return TransactionDto(
      id: json['id'] as String,
      title: json['title'] as String,
      date: json['date'] as String,
      amount: (json['amount'] as num).toDouble(),
      isCredit: json['isCredit'] as bool,
    );
  }

  final String id;
  final String title;
  final String date;
  final double amount;
  final bool isCredit;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'date': date,
      'amount': amount,
      'isCredit': isCredit,
    };
  }

  Transaction toDomain() {
    return Transaction(
      id: id,
      title: title,
      date: date,
      amount: amount,
      isCredit: isCredit,
    );
  }
}
