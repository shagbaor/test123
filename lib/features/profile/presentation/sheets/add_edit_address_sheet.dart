import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_bottom_sheet.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/core/widget/app_text_field.dart';
import 'package:vorapicks/features/profile/models/saved_address.dart';
import 'package:vorapicks/features/profile/presentation/providers/saved_addresses_notifier.dart';

class AddEditAddressSheet extends ConsumerStatefulWidget {
  const AddEditAddressSheet({
    this.address,
    super.key,
  });

  final SavedAddress? address;

  @override
  ConsumerState<AddEditAddressSheet> createState() => _AddEditAddressSheetState();
}

class _AddEditAddressSheetState extends ConsumerState<AddEditAddressSheet> {
  late final TextEditingController _labelController;
  late final TextEditingController _streetController;
  late final TextEditingController _cityStateController;
  late AddressIconType _selectedIconType;
  late bool _isDefault;

  @override
  void initState() {
    super.initState();
    final addr = widget.address;
    _labelController = TextEditingController(text: addr?.label ?? '');
    _streetController = TextEditingController(text: addr?.street ?? '');
    _cityStateController = TextEditingController(text: addr?.cityState ?? '');
    _selectedIconType = addr?.iconType ?? AddressIconType.home;
    _isDefault = addr?.isDefault ?? false;
  }

  @override
  void dispose() {
    _labelController.dispose();
    _streetController.dispose();
    _cityStateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(savedAddressesProvider);
    final isEdit = widget.address != null;

    return AppBottomSheet(
      title: isEdit ? 'Edit Address' : 'Add New Address',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppTextField(
            controller: _labelController,
            label: 'Label (e.g. Home, Office)',
          ),
          const Gap(16),
          AppTextField(
            controller: _streetController,
            label: 'Street Address',
          ),
          const Gap(16),
          AppTextField(
            controller: _cityStateController,
            label: 'City, State',
          ),
          const Gap(16),
          // Icon Type Picker
          Text('Address Type', style: context.regular14.copyWith(fontWeight: FontWeight.w500)),
          const Gap(8),
          Row(
            children: [
              _buildTypeButton(AddressIconType.home, 'Home', PhosphorIcons.house()),
              const Gap(10),
              _buildTypeButton(AddressIconType.office, 'Office', PhosphorIcons.buildings()),
              const Gap(10),
              _buildTypeButton(AddressIconType.heart, 'Other', PhosphorIcons.heart()),
            ],
          ),
          const Gap(20),
          // Set as Default switch
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Set as Default', style: context.regular14.copyWith(fontWeight: FontWeight.w500)),
                    Text(
                      'Use this address as your primary delivery target',
                      style: context.regular12.copyWith(color: context.colors.vpMuteText),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _isDefault,
                activeColor: context.colors.vpPrimary,
                onChanged: widget.address?.isDefault == true
                    ? null // Prevent toggling off the default address directly
                    : (val) => setState(() => _isDefault = val),
              ),
            ],
          ),
          const Gap(28),
          AppButton(
            text: isEdit ? 'Save Changes' : 'Add Address',
            isLoading: state.isLoading,
            onPressed: () async {
              final label = _labelController.text.trim();
              final street = _streetController.text.trim();
              final cityState = _cityStateController.text.trim();

              if (label.isEmpty || street.isEmpty || cityState.isEmpty) {
                AppNotification.error('All fields are required');
                return;
              }

              final newAddress = SavedAddress(
                id: widget.address?.id ?? 'addr_${DateTime.now().millisecondsSinceEpoch}',
                label: label,
                street: street,
                cityState: cityState,
                iconType: _selectedIconType,
                isDefault: _isDefault,
              );

              final notifier = ref.read(savedAddressesProvider.notifier);
              final success = isEdit
                  ? await notifier.editAddress(newAddress)
                  : await notifier.addAddress(newAddress);

              if (success && context.mounted) {
                AppNotification.success(
                  isEdit ? 'Address updated successfully' : 'Address added successfully',
                );
                Navigator.of(context).pop();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTypeButton(AddressIconType type, String name, IconData iconData) {
    final isSelected = _selectedIconType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedIconType = type),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? context.colors.vpPrimary.withValues(alpha: 0.08) : Colors.transparent,
            border: Border.all(
              color: isSelected ? context.colors.vpPrimary : context.colors.vpStroke,
              width: 1.2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                iconData,
                size: 16,
                color: isSelected ? context.colors.vpPrimary : context.colors.vpTextColor,
              ),
              const Gap(6),
              Text(
                name,
                style: context.semiBold16.copyWith(
                  fontSize: 14,
                  color: isSelected ? context.colors.vpPrimary : context.colors.vpTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
