import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/features/profile/presentation/providers/saved_addresses_notifier.dart';
import 'package:vorapicks/features/profile/presentation/sheets/add_edit_address_sheet.dart';
import 'package:vorapicks/features/profile/presentation/widgets/saved_address_card.dart';

@RoutePage()
class SavedAddressesPage extends ConsumerStatefulWidget {
  const SavedAddressesPage({super.key});

  @override
  ConsumerState<SavedAddressesPage> createState() => _SavedAddressesPageState();
}

class _SavedAddressesPageState extends ConsumerState<SavedAddressesPage> {
  @override
  void initState() {
    super.initState();
    // Fetch initial list
    Future.microtask(() {
      ref.read(savedAddressesProvider.notifier).refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(savedAddressesProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              child: Row(
                children: [
                  const AppBackButton(),
                  const Gap(16),
                  Text(
                    'Saved Addresses',
                    style: context.semiBold20,
                  ),
                ],
              ),
            ),
            Expanded(
              child: state.isLoading && state.addresses.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : ListView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      children: [
                        if (state.addresses.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 60),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  PhosphorIcons.mapPin(PhosphorIconsStyle.light),
                                  size: 64,
                                  color: context.colors.vpMuteText,
                                ),
                                const Gap(16),
                                Text(
                                  'No saved addresses yet',
                                  style: context.semiBold16,
                                ),
                                const Gap(6),
                                Text(
                                  'Add your locations to speed up checkout',
                                  style: context.regular14.copyWith(
                                    color: context.colors.vpMuteText,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          )
                        else
                          ...state.addresses.map(
                            (addr) => SavedAddressCard(address: addr),
                          ),
                        const Gap(12),
                        // Add Address Button
                        GestureDetector(
                          onTap: () {
                            context.showBottomSheet(
                              child: const AddEditAddressSheet(),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  PhosphorIcons.plus(),
                                  color: context.colors.vpPrimary,
                                  size: 16,
                                ),
                                const Gap(6),
                                Text(
                                  'Add New',
                                  style: context.semiBold16.copyWith(
                                    color: context.colors.vpPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Gap(24),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
