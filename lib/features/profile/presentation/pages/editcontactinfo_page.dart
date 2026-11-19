import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_text_field.dart';
import 'package:vorapicks/features/profile/presentation/providers/profile_notifier.dart';

@RoutePage()
class EditcontactinfoPage extends ConsumerStatefulWidget {
  const EditcontactinfoPage({super.key});

  @override
  ConsumerState<EditcontactinfoPage> createState() => _EditcontactinfoPageState();
}

class _EditcontactinfoPageState extends ConsumerState<EditcontactinfoPage> {
  late final TextEditingController _businessNameController;
  late final TextEditingController _ownerNameController;
  late final TextEditingController _cacNumberController;
  late final TextEditingController _taxIdController;
  late final TextEditingController _businessAddressController;
  late final TextEditingController _businessTypeController;
  late final TextEditingController _stateController;
  late final TextEditingController _cityAreaController;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(profileProvider);
    _businessNameController = TextEditingController(text: profile.businessName);
    _ownerNameController = TextEditingController(text: profile.ownerName);
    _cacNumberController = TextEditingController(text: profile.cacNumber);
    _taxIdController = TextEditingController(text: profile.taxId);
    _businessAddressController = TextEditingController(text: profile.businessAddress);
    _businessTypeController = TextEditingController(text: profile.businessType);
    _stateController = TextEditingController(text: profile.stateName);
    _cityAreaController = TextEditingController(text: profile.cityArea);
  }

  @override
  void dispose() {
    _businessNameController.dispose();
    _ownerNameController.dispose();
    _cacNumberController.dispose();
    _taxIdController.dispose();
    _businessAddressController.dispose();
    _businessTypeController.dispose();
    _stateController.dispose();
    _cityAreaController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    final success = await ref.read(profileProvider.notifier).updateSellerBusinessInfo(
          businessName: _businessNameController.text.trim(),
          ownerName: _ownerNameController.text.trim(),
          cacNumber: _cacNumberController.text.trim(),
          taxId: _taxIdController.text.trim(),
          businessAddress: _businessAddressController.text.trim(),
          businessType: _businessTypeController.text.trim(),
          stateName: _stateController.text.trim(),
          cityArea: _cityAreaController.text.trim(),
        );

    if (mounted && success) {
      context.router.maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.router.maybePop(),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: context.colors.vpLightGrey,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        PhosphorIcons.arrowLeft(),
                        color: context.colors.vpTextColor,
                        size: 20,
                      ),
                    ),
                  ),
                  const Gap(14),
                  Text(
                    'Edit Contact Information',
                    style: context.semiBold20.copyWith(
                      color: context.colors.vpTextColor,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  children: [
                    AppTextField(
                      controller: _businessNameController,
                      title: 'Business Name',
                    ),
                    const Gap(16),
                    AppTextField(
                      controller: _ownerNameController,
                      title: 'Owner Name',
                    ),
                    const Gap(16),
                    AppTextField(
                      controller: _cacNumberController,
                      title: 'CAC Number',
                    ),
                    const Gap(16),
                    AppTextField(
                      controller: _taxIdController,
                      title: 'Tax ID (TIN)',
                    ),
                    const Gap(16),
                    AppTextField(
                      controller: _businessAddressController,
                      title: 'Business Address',
                    ),
                    const Gap(16),
                    AppTextField(
                      controller: _businessTypeController,
                      title: 'Business Type',
                    ),
                    const Gap(16),
                    AppTextField(
                      controller: _stateController,
                      title: 'State',
                    ),
                    const Gap(16),
                    AppTextField(
                      controller: _cityAreaController,
                      title: 'City / Area',
                    ),
                    const Gap(32),
                    AppButton(
                      text: 'Save Changes',
                      isLoading: state.isLoading,
                      onPressed: _handleSave,
                      backgroundColor: context.colors.vpGreen,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    const Gap(24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

