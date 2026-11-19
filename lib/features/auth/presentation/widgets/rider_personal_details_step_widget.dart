import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_text_field.dart';
import 'package:vorapicks/features/auth/presentation/providers/rider_registration_notifier.dart';

class RiderPersonalDetailsStepWidget extends ConsumerStatefulWidget {
  const RiderPersonalDetailsStepWidget({
    super.key,
    this.onSkip,
  });

  final VoidCallback? onSkip;

  @override
  ConsumerState<RiderPersonalDetailsStepWidget> createState() =>
      _RiderPersonalDetailsStepWidgetState();
}

class _RiderPersonalDetailsStepWidgetState
    extends ConsumerState<RiderPersonalDetailsStepWidget> {
  late final TextEditingController _fullNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _ninController;
  late final TextEditingController _stateController;
  late final TextEditingController _cityController;

  @override
  void initState() {
    super.initState();
    final state = ref.read(riderRegistrationProvider);
    _fullNameController = TextEditingController(text: state.fullName);
    _phoneController = TextEditingController(text: state.phoneNumber);
    _ninController = TextEditingController(text: state.ninNumber);
    _stateController = TextEditingController(text: state.state);
    _cityController = TextEditingController(text: state.city);
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _ninController.dispose();
    _stateController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  void _onFieldChanged() {
    ref.read(riderRegistrationProvider.notifier).updatePersonalDetails(
          fullName: _fullNameController.text,
          phoneNumber: _phoneController.text,
          ninNumber: _ninController.text,
          stateName: _stateController.text,
          city: _cityController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(riderRegistrationProvider);
    final notifier = ref.read(riderRegistrationProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          controller: _fullNameController,
          title: "Owner's Full Name",
          isRequired: true,
          hint: 'Legal name on ID',
          onChanged: (_) => _onFieldChanged(),
        ),
        const Gap(16),
        AppTextField(
          controller: _phoneController,
          title: 'Phone Number',
          isRequired: true,
          hint: 'E.g: Abia',
          keyboardType: TextInputType.phone,
          onChanged: (_) => _onFieldChanged(),
        ),
        const Gap(16),
        AppTextField(
          controller: _ninController,
          title: 'NIN Number',
          isRequired: true,
          hint: 'E.g: Cooperative',
          keyboardType: TextInputType.number,
          onChanged: (_) => _onFieldChanged(),
        ),
        const Gap(16),
        AppTextField(
          controller: _stateController,
          title: 'State',
          isRequired: true,
          hint: 'E.g: Abia',
          onChanged: (_) => _onFieldChanged(),
        ),
        const Gap(16),
        AppTextField(
          controller: _cityController,
          title: 'City / Area',
          isRequired: true,
          hint: 'E.g: Epe',
          onChanged: (_) => _onFieldChanged(),
        ),
        const Gap(28),
        AppButton(
          onPressed: state.isStep1Valid ? notifier.nextStep : null,
          backgroundColor: context.colors.vpGreen,
          text: 'Continue',
        ),
        const Gap(12),
        AppButton.secondary(
          onPressed: widget.onSkip ?? () => Navigator.of(context).maybePop(),
          backgroundColor: context.colors.vpInputBg,
          foregroundColor: context.colors.vpMuteText,
          text: 'Skip',
        ),
      ],
    );
  }
}
