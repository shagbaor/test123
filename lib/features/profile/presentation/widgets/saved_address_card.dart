import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/profile/models/saved_address.dart';
import 'package:vorapicks/features/profile/presentation/providers/saved_addresses_notifier.dart';
import 'package:vorapicks/features/profile/presentation/sheets/add_edit_address_sheet.dart';

class SavedAddressCard extends ConsumerWidget {
  const SavedAddressCard({
    required this.address,
    super.key,
  });

  final SavedAddress address;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(savedAddressesProvider.notifier);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: address.isDefault ? context.colors.vpPrimary : context.colors.vpStroke,
          width: address.isDefault ? 1.5 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: context.colors.vpLightGrey,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  address.icon,
                  color: context.colors.vpTextColor,
                  size: 20,
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          address.label,
                          style: context.semiBold16.copyWith(fontSize: 15),
                        ),
                        if (address.isDefault) ...[
                          const Gap(8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: context.colors.vpGreenLight,
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              'Default',
                              style: context.regular12.copyWith(
                                color: context.colors.vpGreen,
                                fontWeight: FontWeight.w600,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const Gap(4),
                    Text(
                      address.street,
                      style: context.regular14.copyWith(
                        color: context.colors.vpTextColor.withValues(alpha: 0.8),
                      ),
                    ),
                    Text(
                      address.cityState,
                      style: context.regular12.copyWith(
                        color: context.colors.vpMuteText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(16),
          // Action Buttons row
          Row(
            children: [
              if (!address.isDefault) ...[
                Expanded(
                  child: AppButton.secondary(
                    text: 'Set as Default',
                    height: 38,
                    onPressed: () => notifier.setDefault(address.id),
                  ),
                ),
                const Gap(8),
              ],
              Expanded(
                child: AppButton.secondary(
                  text: 'Edit',
                  height: 38,
                  onPressed: () {
                    context.showBottomSheet(
                      child: AddEditAddressSheet(address: address),
                    );
                  },
                ),
              ),
              const Gap(8),
              // Delete Button
              GestureDetector(
                onTap: () => notifier.deleteAddress(address.id),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: context.colors.vpRed.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: context.colors.vpRed.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Icon(
                    PhosphorIcons.trash(),
                    color: context.colors.vpRed,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
