import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_bottom_sheet.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/core/widget/app_text_field.dart';
import 'package:vorapicks/features/catalog/models/seller_product.dart';
import 'package:vorapicks/features/catalog/presentation/providers/seller_products_notifier.dart';
import 'package:vorapicks/features/catalog/presentation/widgets/product_dropdown_field.dart';
import 'package:vorapicks/gen/assets.gen.dart';

class AddProductSheet extends ConsumerStatefulWidget {
  const AddProductSheet({this.productToEdit, super.key});

  final SellerProduct? productToEdit;

  @override
  ConsumerState<AddProductSheet> createState() => _AddProductSheetState();
}

class _AddProductSheetState extends ConsumerState<AddProductSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _priceController;
  late final TextEditingController _stockController;
  late final TextEditingController _descriptionController;

  late String _selectedCategory;
  late String _selectedUnit;
  late String _selectedStatus;
  String? _selectedImagePath;

  final ImagePicker _picker = ImagePicker();

  final List<String> _categories = [
    'Vegetables',
    'Farm & Dairy',
    'Fruits',
    'Grains',
  ];

  final List<String> _units = [
    'per kg',
    'per piece',
    'per crate',
    'per bag',
    'per bundle',
  ];

  @override
  void initState() {
    super.initState();
    final edit = widget.productToEdit;
    _nameController = TextEditingController(text: edit?.title ?? '');
    _priceController = TextEditingController(
      text: edit != null ? edit.price.toStringAsFixed(0) : '',
    );
    _stockController = TextEditingController(
      text: edit != null ? edit.stockQuantity.toString() : '50',
    );
    _descriptionController = TextEditingController(
      text: edit?.description ?? '',
    );

    _selectedCategory = edit?.category ?? _categories.first;
    _selectedUnit = edit?.unit ?? _units.first;
    _selectedStatus = edit?.status ?? 'Live';
    _selectedImagePath = edit?.imageAsset;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImageFromGallery() async {
    try {
      final pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (pickedFile != null) {
        setState(() {
          _selectedImagePath = pickedFile.path;
        });
      }
    } catch (e) {
      setState(() {
        _selectedImagePath = Assets.images.tomato1.path;
      });
      AppNotification.info('Selected sample produce image');
    }
  }

  void _onSaveProduct() {
    final name = _nameController.text.trim();
    final priceStr = _priceController.text.trim();
    final stockStr = _stockController.text.trim();
    final description = _descriptionController.text.trim();

    if (name.isEmpty || priceStr.isEmpty) {
      AppNotification.error('Please enter product name and price');
      return;
    }

    final price = double.tryParse(priceStr) ?? 1000.0;
    final stock = int.tryParse(stockStr) ?? 50;

    final notifier = ref.read(sellerProductsProvider.notifier);

    if (widget.productToEdit != null) {
      final updated = widget.productToEdit!.copyWith(
        title: name,
        category: _selectedCategory,
        price: price,
        unit: _selectedUnit,
        stockQuantity: stock,
        status: _selectedStatus,
        imageAsset: _selectedImagePath,
        description: description,
      );
      notifier.editProduct(updated);
      AppNotification.success('Product "$name" updated successfully');
    } else {
      notifier.addProduct(
        title: name,
        category: _selectedCategory,
        price: price,
        unit: _selectedUnit,
        stockQuantity: stock,
        status: _selectedStatus,
        imageAsset: _selectedImagePath,
        description: description,
      );
      AppNotification.success('Product "$name" added successfully');
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.productToEdit != null;
    final imagePath = _selectedImagePath;

    return AppBottomSheet(
      title: isEditing ? 'Edit Product' : 'Add New Product',
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Product Image',
            style: context.regular14.copyWith(
              color: context.colors.vpTextColor,
            ),
          ),
          const Gap(8),
          if (imagePath != null && imagePath.isNotEmpty)
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: context.colors.vpInputBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: context.colors.vpStroke),
              ),
              child: Row(
                children: [
                  const Gap(12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      width: 96,
                      height: 96,
                      child: imagePath.startsWith('assets/')
                          ? Image.asset(imagePath, fit: BoxFit.cover)
                          : (File(imagePath).existsSync()
                                ? Image.file(
                                    File(imagePath),
                                    fit: BoxFit.cover,
                                  )
                                : ColoredBox(
                                    color: context.colors.vpInputBg,
                                    child: Icon(
                                      PhosphorIcons.image(),
                                      color: context.colors.vpMuteText,
                                      size: 24,
                                    ),
                                  )),
                    ),
                  ),
                  const Gap(16),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Image Selected',
                          style: context.semiBold16.copyWith(
                            fontSize: 14,
                            color: context.colors.vpTextColor,
                          ),
                        ),
                        const Gap(8),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: _pickImageFromGallery,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: context.colors.vpGreen.withValues(
                                    alpha: 0.12,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      PhosphorIcons.image(),
                                      color: context.colors.vpGreen,
                                      size: 14,
                                    ),
                                    const Gap(4),
                                    Text(
                                      'Change',
                                      style: context.semiBold16.copyWith(
                                        color: context.colors.vpGreen,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const Gap(10),
                            GestureDetector(
                              onTap: () =>
                                  setState(() => _selectedImagePath = null),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: context.colors.vpRed.withValues(
                                    alpha: 0.12,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      PhosphorIcons.trash(),
                                      color: context.colors.vpRed,
                                      size: 14,
                                    ),
                                    const Gap(4),
                                    Text(
                                      'Remove',
                                      style: context.semiBold16.copyWith(
                                        color: context.colors.vpRed,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          else
            GestureDetector(
              onTap: _pickImageFromGallery,
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                  color: context.colors.vpInputBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: context.colors.vpGreen.withValues(alpha: 0.5),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      PhosphorIcons.imageSquare(),
                      color: context.colors.vpGreen,
                      size: 28,
                    ),
                    const Gap(6),
                    Text(
                      'Select Image from Gallery',
                      style: context.semiBold16.copyWith(
                        color: context.colors.vpGreen,
                        fontSize: 14,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      'JPEG, PNG or WEBP from photo library',
                      style: context.regular12.copyWith(
                        color: context.colors.vpMuteText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const Gap(16),
          AppTextField(
            controller: _nameController,
            title: 'Product Name',
            isRequired: true,
            hint: 'e.g. Fresh Tomatoes',
          ),
          const Gap(16),
          Text(
            'Category *',
            style: context.regular14.copyWith(
              color: context.colors.vpTextColor,
            ),
          ),
          const Gap(6),
          ProductDropdownField<String>(
            value: _selectedCategory,
            items: _categories,
            onChanged: (val) {
              if (val != null) {
                setState(() => _selectedCategory = val);
              }
            },
          ),
          const Gap(16),
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  controller: _priceController,
                  title: 'Price (₦)',
                  isRequired: true,
                  hint: '0.00',
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Unit',
                      style: context.regular14.copyWith(
                        color: context.colors.vpTextColor,
                      ),
                    ),
                    const Gap(6),
                    ProductDropdownField<String>(
                      value: _selectedUnit,
                      items: _units,
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedUnit = val);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(16),
          Text(
            'Stock Quantity *',
            style: context.regular14.copyWith(
              color: context.colors.vpTextColor,
            ),
          ),
          const Gap(6),
          AppTextField(
            controller: _stockController,
            hint: 'e.g. 50',
            keyboardType: TextInputType.number,
          ),
          const Gap(16),
          Text(
            'Description',
            style: context.regular14.copyWith(
              color: context.colors.vpTextColor,
            ),
          ),
          const Gap(6),
          AppTextField(
            controller: _descriptionController,
            hint:
                "Describe your product — freshness, origin, how it's grown...",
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
                  onPressed: _onSaveProduct,
                  backgroundColor: context.colors.vpGreen,
                  text: isEditing ? 'Save Changes' : 'Add Product',
                ),
              ),
            ],
          ),
          const Gap(12),
        ],
      ),
    );
  }
}
