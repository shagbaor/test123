import 'package:flutter/material.dart';

@immutable
class WalletState {
  const WalletState({
    this.balance = 0.0,
    this.totalAdded = 0.0,
    this.totalSpent = 0.0,
    this.topUpCount = 0,
    this.orderCount = 0,
    this.transactions = const [],
    this.activeTab = WalletTab.walletHistory,
    this.activeFilter = TransactionFilter.all,
    this.splitHistoryCount = 0,
    this.isLoading = false,
    this.error,
  });

  final double balance;
  final double totalAdded;
  final double totalSpent;
  final int topUpCount;
  final int orderCount;
  final List<Transaction> transactions;
  final WalletTab activeTab;
  final TransactionFilter activeFilter;
  final int splitHistoryCount;
  final bool isLoading;
  final String? error;

  WalletState copyWith({
    double? balance,
    double? totalAdded,
    double? totalSpent,
    int? topUpCount,
    int? orderCount,
    List<Transaction>? transactions,
    WalletTab? activeTab,
    TransactionFilter? activeFilter,
    int? splitHistoryCount,
    bool? isLoading,
    Object? error = _sentinel,
  }) {
    return WalletState(
      balance: balance ?? this.balance,
      totalAdded: totalAdded ?? this.totalAdded,
      totalSpent: totalSpent ?? this.totalSpent,
      topUpCount: topUpCount ?? this.topUpCount,
      orderCount: orderCount ?? this.orderCount,
      transactions: transactions ?? this.transactions,
      activeTab: activeTab ?? this.activeTab,
      activeFilter: activeFilter ?? this.activeFilter,
      splitHistoryCount: splitHistoryCount ?? this.splitHistoryCount,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error as String?,
    );
  }

  List<Transaction> get filteredTransactions {
    switch (activeFilter) {
      case TransactionFilter.all:
        return transactions;
      case TransactionFilter.credit:
        return transactions.where((t) => t.isCredit).toList();
      case TransactionFilter.debit:
        return transactions.where((t) => !t.isCredit).toList();
    }
  }
}

const _sentinel = Object();

enum WalletTab { walletHistory, splitHistory }

enum TransactionFilter { all, credit, debit }

@immutable
class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.date,
    required this.amount,
    required this.isCredit,
  });

  final String id;
  final String title;
  final String date;
  final double amount;
  final bool isCredit;
}
