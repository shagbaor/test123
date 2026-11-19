import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/base/input_formatters.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_bottom_sheet.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_text_field.dart';
import 'package:vorapicks/features/orders/presentation/providers/personal_shopping_notifier.dart';

class PersonalShoppingRequestSheet extends ConsumerStatefulWidget {
  const PersonalShoppingRequestSheet({super.key});

  @override
  ConsumerState<PersonalShoppingRequestSheet> createState() =>
      _PersonalShoppingRequestSheetState();
}

class _PersonalShoppingRequestSheetState
    extends ConsumerState<PersonalShoppingRequestSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _itemsController;
  late final TextEditingController _budgetController;
  late final TextEditingController _notesController;

  String _selectedTimeFrame = 'Tomorrow';
  int _itemsCharCount = 0;

  @override
  void initState() {
    super.initState();
    _itemsController = TextEditingController();
    _budgetController = TextEditingController();
    _notesController = TextEditingController();

    _itemsController.addListener(() {
      setState(() {
        _itemsCharCount = _itemsController.text.length;
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(personalShoppingProvider.notifier).reset();
    });
  }

  @override
  void dispose() {
    _itemsController.dispose();
    _budgetController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(personalShoppingProvider);

    return AppBottomSheet(
      title: 'Personal Shopping Request',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Items Description Field
            Stack(
              children: [
                AppTextField(
                  controller: _itemsController,
                  title: 'What do you need?',
                  isRequired: true,
                  hint: 'I need 5kg of tomatoes and a bag of rice 25kg',
                  maxLines: 4,
                  minLines: 3,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(500),
                  ],
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'Please describe what you need';
                    }
                    return null;
                  },
                ),
                Positioned(
                  bottom: 8,
                  right: 12,
                  child: Text(
                    '$_itemsCharCount/500',
                    style: context.regular12.copyWith(
                      color: context.colors.vpMuteText,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
            const Gap(20),

            // Timeframe selection
            Text(
              'When do you need it?',
              style: context.regular14.copyWith(
                color: context.colors.vpTextColor,
              ),
            ),
            const Gap(10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ['Today', 'Tomorrow', 'This week', 'Flexible'].map((
                option,
              ) {
                final isSelected = _selectedTimeFrame == option;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedTimeFrame = option;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? context.colors.vpGreen
                          : context.colors.vpGrey,
                      borderRadius: BorderRadius.circular(20),
                      border: isSelected
                          ? null
                          : Border.all(
                              color: context.colors.vpStroke,
                              width: 0.8,
                            ),
                    ),
                    child: Text(
                      option,
                      style: context.regular14.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isSelected
                            ? context.colors.vpWhite
                            : context.colors.vpMuteText,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const Gap(20),

            // Budget Field
            AppTextField(
              controller: _budgetController,
              title: 'Your Budget',
              isRequired: true,
              hint: '50,000.00',
              prefix: Padding(
                padding: const EdgeInsets.only(left: 12, right: 8),
                child: Text(
                  '₦',
                  style: context.medium16.copyWith(
                    color: context.colors.vpTextColor,
                  ),
                ),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [
                ThousandsSeparatorFormatter(),
              ],
              validator: (val) {
                if (val == null || val.trim().isEmpty) {
                  return 'Please enter your budget';
                }
                final cleaned = val.replaceAll(RegExp(r'[^\d]'), '');
                final amount = double.tryParse(cleaned);
                if (amount == null || amount <= 0) {
                  return 'Please enter a valid budget';
                }
                return null;
              },
            ),
            const Gap(20),

            // Additional Notes Field
            AppTextField(
              controller: _notesController,
              title: 'Additional Note (optional)',
              hint: 'Any other thing you would like the shopper to know...',
              maxLines: 3,
            ),
            if (state.error != null) ...[
              const Gap(12),
              Text(
                state.error!,
                style: context.regular12.copyWith(
                  color: context.colors.vpRed,
                ),
              ),
            ],
            const Gap(28),

            // Submit Button
            AppButton(
              text: 'Submit Request',
              isLoading: state.isLoading,
              onPressed: () async {
                if (!_formKey.currentState!.validate()) return;
                final items = _itemsController.text.trim();
                final budgetString = _budgetController.text.replaceAll(
                  RegExp(r'[^\d]'),
                  '',
                );
                final budget = double.tryParse(budgetString) ?? 0.0;
                final notes = _notesController.text.trim();

                final router = context.router;
                final navigator = Navigator.of(context);

                final success = await ref
                    .read(personalShoppingProvider.notifier)
                    .submit(
                      itemsDescription: items,
                      deliveryTimeFrame: _selectedTimeFrame,
                      budget: budget,
                      additionalNotes: notes.isEmpty ? null : notes,
                    );

                if (success && mounted) {
                  navigator.pop();
                  router.push(const RequestSubmittedRoute());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
