import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_bottom_sheet.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_text_field.dart';

class AddSuggestionSheet extends StatefulWidget {
  const AddSuggestionSheet({
    required this.buyerName,
    super.key,
    this.onSuggestionAdded,
  });

  final String buyerName;
  final void Function({
    required String title,
    required String price,
    required String unit,
    required String note,
  })?
  onSuggestionAdded;

  @override
  State<AddSuggestionSheet> createState() => _AddSuggestionSheetState();
}

class _AddSuggestionSheetState extends State<AddSuggestionSheet> {
  late final TextEditingController _quantityController;
  late final TextEditingController _priceController;
  late final TextEditingController _noteController;

  String _selectedProduct = 'Red Onions (2kg)';

  final List<String> _catalogProducts = [
    'Red Onions (2kg)',
    'Fresh Tomatoes (3kg)',
    'Spinach Bundle (1kg)',
    'Sweet Potatoes (2kg)',
    'Organic Carrots (1kg)',
  ];

  @override
  void initState() {
    super.initState();
    _quantityController = TextEditingController(text: 'bag');
    _priceController = TextEditingController(text: '3.00');
    _noteController = TextEditingController(text: 'Large and firm');
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _priceController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _onSendSuggestion() {
    final title = _selectedProduct;
    final priceVal = _priceController.text.trim();
    final price = priceVal.startsWith(r'$') ? priceVal : r'$' + priceVal;
    final unit = _quantityController.text.trim();
    final note = _noteController.text.trim();

    widget.onSuggestionAdded?.call(
      title: title,
      price: price.isEmpty ? r'$3.00' : price,
      unit: unit.isEmpty ? 'bag' : unit,
      note: note,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      title: 'Add Suggestion for ${widget.buyerName}',
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Recommend products from your farm to fulfill this request.',
            style: context.regular12.copyWith(
              color: context.colors.vpMuteText,
            ),
          ),
          const Gap(20),
          Text(
            'Select Product from Catalog *',
            style: context.regular14.copyWith(
              color: context.colors.vpTextColor,
            ),
          ),
          const Gap(6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: context.colors.vpInputBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: context.colors.vpStroke),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedProduct,
                isExpanded: true,
                icon: Icon(
                  PhosphorIcons.caretDown(),
                  color: context.colors.vpIconColor,
                  size: 18,
                ),
                style: context.regular14.copyWith(
                  color: context.colors.vpTextColor,
                ),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedProduct = val);
                },
                items: _catalogProducts.map((item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
              ),
            ),
          ),
          const Gap(16),
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  controller: _quantityController,
                  title: 'Unit',
                  isRequired: true,
                  hint: 'e.g. bag, bundle, kg',
                ),
              ),
              const Gap(12),
              Expanded(
                child: AppTextField(
                  controller: _priceController,
                  title: 'Price (\$)',
                  isRequired: true,
                  hint: '3.00',
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),
          AppTextField(
            controller: _noteController,
            title: 'Note for Buyer (Optional)',
            hint: 'e.g. Large and firm, freshly harvested',
            maxLines: 3,
          ),
          const Gap(24),
          Row(
            children: [
              Expanded(
                child: AppButton.secondary(
                  onPressed: () => Navigator.of(context).pop(),
                  backgroundColor: context.colors.vpWhite,
                  borderSide: BorderSide(color: context.colors.vpStroke),
                  foregroundColor: context.colors.vpTextColor,
                  text: 'Cancel',
                ),
              ),
              const Gap(12),
              Expanded(
                child: AppButton(
                  onPressed: _onSendSuggestion,
                  backgroundColor: context.colors.vpGreen,
                  text: 'Send Suggestion',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
