import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/cart/models/cart_state.dart';
import 'package:vorapicks/features/cart/models/split_bill_state.dart';
import 'package:vorapicks/features/cart/presentation/providers/cart_notifier.dart';
import 'package:vorapicks/features/profile/presentation/providers/profile_notifier.dart';

final splitBillProvider =
    StateNotifierProvider<SplitBillNotifier, SplitBillState>((ref) {
  return SplitBillNotifier(ref);
});

final splitBillDraftProvider =
    StateNotifierProvider.autoDispose<SplitBillNotifier, SplitBillState>((ref) {
  final committed = ref.read(splitBillProvider);
  return SplitBillNotifier(ref, initialState: committed.copyWith(isReviewMode: false));
});

class SplitBillNotifier extends StateNotifier<SplitBillState> {
  SplitBillNotifier(this.ref, {SplitBillState? initialState})
      : super(initialState ?? const SplitBillState()) {
    _initialize();
    _listenToCartChanges();
  }

  final Ref ref;

  void commit(SplitBillState newState) {
    state = newState;
  }

  void _initialize() {
    _recalculate();
  }

  void _listenToCartChanges() {
    ref.listen<CartState>(cartProvider, (previous, next) {
      final prevTotal = previous?.cart?.total.amount ?? 0.0;
      final nextTotal = next.cart?.total.amount ?? 0.0;

      if (prevTotal != nextTotal) {
        _handleCartTotalChanged(nextTotal);
      }
    });
  }

  void _handleCartTotalChanged(double newTotal) {
    if (state.isActive) {
      if (state.method == SplitMethod.equal || state.method == SplitMethod.percent) {
        _recalculate();
      } else if (state.method == SplitMethod.custom) {
        // Keep active but mark as stale/warning by setting an error
        state = state.copyWith(
          error: 'Cart total updated. Please adjust your split shares.',
        );
      }
    } else {
      // In draft mode, update calculations directly
      _recalculate();
    }
  }

  double get _cartTotal =>
      ref.read(cartProvider).cart?.total.amount ?? 0.0;

  void enterSetupMode() {
    state = state.copyWith(isReviewMode: false);
  }

  void setMethod(SplitMethod method) {
    state = state.copyWith(method: method);
    _recalculate();
  }

  void clearEmailError() {
    if (state.emailError != null) {
      state = state.copyWith(emailError: null);
    }
  }

  void addPartner(String name, String email) {
    state = state.copyWith(emailError: null);

    final cleanName = name.trim();
    final cleanEmail = email.trim();

    // Check duplicates
    final exists = state.partners.any((p) => p.email.toLowerCase() == cleanEmail.toLowerCase());
    if (exists) {
      state = state.copyWith(emailError: 'This person is already added');
      return;
    }

    // Check duplicate with self (initiator)
    final profile = ref.read(profileProvider);
    if (profile.email.toLowerCase() == cleanEmail.toLowerCase()) {
      state = state.copyWith(emailError: 'You cannot add yourself');
      return;
    }

    final newPartner = SplitPerson(name: cleanName, email: cleanEmail);
    state = state.copyWith(
      partners: [...state.partners, newPartner],
    );

    _recalculate();
  }

  void removePartner(int index) {
    if (index < 0 || index >= state.partners.length) return;
    final updated = [...state.partners]..removeAt(index);
    state = state.copyWith(partners: updated);
    _recalculate();
  }

  void updatePartnerAmount(int index, double amount) {
    if (index < 0 || index >= state.partners.length) return;
    final updated = [...state.partners];
    updated[index] = updated[index].copyWith(amount: amount);
    state = state.copyWith(partners: updated);
  }

  void updatePartnerPercentage(int index, double percent) {
    if (index < 0 || index >= state.partners.length) return;
    final updated = [...state.partners];
    updated[index] = updated[index].copyWith(
      percentage: percent,
      amount: _cartTotal * (percent / 100.0),
    );
    state = state.copyWith(partners: updated);
  }

  void updateInitiatorAmount(double amount) {
    state = state.copyWith(initiatorAmount: amount);
  }

  void updateInitiatorPercentage(double percent) {
    state = state.copyWith(
      initiatorPercentage: percent,
      initiatorAmount: _cartTotal * (percent / 100.0),
    );
  }

  void setReviewMode(bool value) {
    state = state.copyWith(isReviewMode: value);
  }

  void _recalculate() {
    final total = _cartTotal;
    final count = state.partners.length;

    if (state.method == SplitMethod.equal) {
      final share = total / (count + 1);
      final roundedShare = double.parse(share.toStringAsFixed(2));

      // Make sure the sum matches exactly the total due to rounding
      final sumOfPartners = roundedShare * count;
      final initiatorShare = double.parse((total - sumOfPartners).toStringAsFixed(2));

      final updatedPartners = state.partners.map((p) {
        return p.copyWith(
          amount: roundedShare,
          percentage: (100.0 / (count + 1)),
        );
      }).toList();

      state = state.copyWith(
        partners: updatedPartners,
        initiatorAmount: initiatorShare,
        initiatorPercentage: (100.0 / (count + 1)),
      );
    } else if (state.method == SplitMethod.percent) {
      // By default, split percentage equally if not yet customized
      final defaultPercent = 100.0 / (count + 1);
      final updatedPartners = state.partners.map((p) {
        final pct = p.percentage == 0.0 ? defaultPercent : p.percentage;
        return p.copyWith(
          percentage: pct,
          amount: total * (pct / 100.0),
        );
      }).toList();

      final initPct = state.initiatorPercentage == 0.0 ? defaultPercent : state.initiatorPercentage;
      state = state.copyWith(
        partners: updatedPartners,
        initiatorPercentage: initPct,
        initiatorAmount: total * (initPct / 100.0),
      );
    } else {
      // Custom Split
      final defaultShare = total / (count + 1);
      final updatedPartners = state.partners.map((p) {
        final amt = p.amount == 0.0 ? defaultShare : p.amount;
        return p.copyWith(
          amount: amt,
        );
      }).toList();

      final initAmt = state.initiatorAmount == 0.0 ? defaultShare : state.initiatorAmount;
      state = state.copyWith(
        partners: updatedPartners,
        initiatorAmount: initAmt,
      );
    }
  }

  Future<bool> submitSplitRequests() async {
    state = state.copyWith(isSubmitting: true, error: null);
    try {
      await Future.delayed(const Duration(seconds: 2));
      state = state.copyWith(isSubmitting: false, isActive: true);
      AppNotification.success('Split requests sent successfully!');
      ref.read(splitBillProvider.notifier).commit(state);
      return true;
    } catch (e) {
      state = state.copyWith(isSubmitting: false, error: e.toString());
      return false;
    }
  }
}
