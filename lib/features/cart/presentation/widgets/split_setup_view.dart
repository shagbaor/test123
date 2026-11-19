import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/base/validators.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_text_field.dart';
import 'package:vorapicks/features/cart/models/split_bill_state.dart';
import 'package:vorapicks/features/cart/presentation/providers/cart_notifier.dart';
import 'package:vorapicks/features/cart/presentation/providers/split_bill_notifier.dart';
import 'package:vorapicks/features/cart/presentation/widgets/split_person_row.dart';
import 'package:vorapicks/features/cart/presentation/widgets/split_tab_selector.dart';
import 'package:vorapicks/features/profile/presentation/providers/profile_notifier.dart';

class SplitSetupView extends ConsumerStatefulWidget {
  const SplitSetupView({super.key});

  @override
  ConsumerState<SplitSetupView> createState() => _SplitSetupViewState();
}

class _SplitSetupViewState extends ConsumerState<SplitSetupView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartState = ref.watch(cartProvider);
    final cart = cartState.cart;
    if (cart == null) return const SizedBox.shrink();

    final total = cart.total.amount;

    final state = ref.watch(splitBillDraftProvider);
    final notifier = ref.read(splitBillDraftProvider.notifier);
    final profile = ref.watch(profileProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Split Method',
          style: context.semiBold16.copyWith(fontSize: 14),
        ),
        const Gap(8),
        const SplitTabSelector(),
        const Gap(20),

        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add People',
                style: context.semiBold16.copyWith(fontSize: 14),
              ),
              const Gap(8),
              AppTextField(
                controller: _nameController,
                hint: 'Name (e.g. EMMANUEL)',
                validator: (val) => AppValidators.required(
                  val,
                  message: 'Name cannot be empty',
                ),
              ),
              const Gap(10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppTextField(
                      controller: _emailController,
                      hint: 'Email (e.g. email@example.com)',
                      errorText: state.emailError,
                      keyboardType: TextInputType.emailAddress,
                      validator: AppValidators.email,
                      onChanged: (value) {
                        notifier.clearEmailError();
                      },
                    ),
                  ),
                  const Gap(10),
                  GestureDetector(
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        notifier.addPartner(
                          _nameController.text,
                          _emailController.text,
                        );
                        final updated = ref.read(splitBillDraftProvider);
                        if (updated.emailError == null) {
                          _nameController.clear();
                          _emailController.clear();
                          _formKey.currentState!.reset();
                          FocusScope.of(context).unfocus();
                        }
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: context.colors.vpGreenLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        PhosphorIcons.userPlus(PhosphorIconsStyle.fill),
                        color: context.colors.vpGreen,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Gap(20),
        Text(
          'Splitting with (${state.partners.length})',
          style: context.regular14.copyWith(
            color: context.colors.vpMuteText,
            fontSize: 13,
          ),
        ),
        const Gap(10),
        SplitPersonRow(
          isInitiator: true,
          name: profile.displayName.isNotEmpty ? profile.displayName : 'You',
          email: profile.email.isNotEmpty ? profile.email : 'Initiator',
          amount: state.initiatorAmount,
          percentage: state.initiatorPercentage,
          method: state.method,
        ),
        const Gap(7),
        ...List.generate(state.partners.length, (index) {
          final partner = state.partners[index];
          final colorIndex = index % SplitBillState.avatarBgColors.length;
          return Padding(
            padding: const EdgeInsets.only(bottom: 7),
            child: SplitPersonRow(
              isInitiator: false,
              index: index,
              name: partner.name,
              email: partner.email,
              amount: partner.amount,
              percentage: partner.percentage,
              method: state.method,
              bgColor: SplitBillState.avatarBgColors[colorIndex],
              textColor: SplitBillState.avatarTextColors[colorIndex],
            ),
          );
        }),

        const Gap(10),
        if (state.method == SplitMethod.percent && !state.isPercentValid)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              'Total percentage is ${state.totalPercent.toStringAsFixed(1)}%. It must equal 100%.',
              style: context.regular12.copyWith(color: context.colors.vpRed),
            ),
          ),
        if (state.method == SplitMethod.custom && !state.isCustomValid(total))
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              'Total split is ${state.totalAmount.naira}. It must equal ${total.naira}.',
              style: context.regular12.copyWith(color: context.colors.vpRed),
            ),
          ),

        const Gap(10),
        AppButton(
          text: 'Review Split (${state.partners.length} people)',
          onPressed: state.isValid(total)
              ? () => notifier.setReviewMode(true)
              : null,
        ),
      ],
    );
  }
}
