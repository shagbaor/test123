import 'package:flutter/material.dart';

enum SplitMethod { equal, custom, percent }

@immutable
class SplitPerson {
  const SplitPerson({
    required this.name,
    required this.email,
    this.amount = 0.0,
    this.percentage = 0.0,
  });

  final String name;
  final String email;
  final double amount;
  final double percentage;

  SplitPerson copyWith({
    String? name,
    String? email,
    double? amount,
    double? percentage,
  }) {
    return SplitPerson(
      name: name ?? this.name,
      email: email ?? this.email,
      amount: amount ?? this.amount,
      percentage: percentage ?? this.percentage,
    );
  }
}

class SplitBillState {
  const SplitBillState({
    this.partners = const [],
    this.method = SplitMethod.equal,
    this.initiatorAmount = 0.0,
    this.initiatorPercentage = 0.0,
    this.isReviewMode = false,
    this.isLoading = false,
    this.isSubmitting = false,
    this.isActive = false,
    this.error,
    this.emailError,
  });

  static final List<Color> avatarBgColors = [
    const Color(0xFFFCE7F3),
    const Color(0xFFFEF3C7),
    const Color(0xFFDBEAFE),
    const Color(0xFFF3E8FF),
    const Color(0xFFFFEDD5),
  ];

  static final List<Color> avatarTextColors = [
    const Color(0xFF9D174D),
    const Color(0xFF92400E),
    const Color(0xFF1E40AF),
    const Color(0xFF6B21A8),
    const Color(0xFF9A3412),
  ];

  final List<SplitPerson> partners;
  final SplitMethod method;
  final double initiatorAmount;
  final double initiatorPercentage;
  final bool isReviewMode;
  final bool isLoading;
  final bool isSubmitting;
  final bool isActive;
  final String? error;
  final String? emailError;

  SplitBillState copyWith({
    List<SplitPerson>? partners,
    SplitMethod? method,
    double? initiatorAmount,
    double? initiatorPercentage,
    bool? isReviewMode,
    bool? isLoading,
    bool? isSubmitting,
    bool? isActive,
    Object? error = _sentinel,
    Object? emailError = _sentinel,
  }) {
    return SplitBillState(
      partners: partners ?? this.partners,
      method: method ?? this.method,
      initiatorAmount: initiatorAmount ?? this.initiatorAmount,
      initiatorPercentage: initiatorPercentage ?? this.initiatorPercentage,
      isReviewMode: isReviewMode ?? this.isReviewMode,
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isActive: isActive ?? this.isActive,
      error: identical(error, _sentinel) ? this.error : error as String?,
      emailError: identical(emailError, _sentinel) ? this.emailError : emailError as String?,
    );
  }

  double get totalPercent {
    double total = initiatorPercentage;
    for (final p in partners) {
      total += p.percentage;
    }
    return total;
  }

  double get totalAmount {
    double total = initiatorAmount;
    for (final p in partners) {
      total += p.amount;
    }
    return total;
  }

  bool get isPercentValid =>
      method != SplitMethod.percent || (totalPercent - 100.0).abs() < 0.05;

  bool isCustomValid(double cartTotal) =>
      method != SplitMethod.custom || (totalAmount - cartTotal).abs() < 0.05;

  bool isValid(double cartTotal) =>
      isPercentValid && isCustomValid(cartTotal) && partners.isNotEmpty;
}

const _sentinel = Object();
