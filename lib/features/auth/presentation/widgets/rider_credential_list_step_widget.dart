import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/auth/models/rider_credential_type.dart';
import 'package:vorapicks/features/auth/presentation/providers/rider_registration_notifier.dart';
import 'package:vorapicks/features/auth/presentation/widgets/rider_credential_card.dart';

class RiderCredentialListStepWidget extends ConsumerWidget {
  const RiderCredentialListStepWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(riderRegistrationProvider);
    final notifier = ref.read(riderRegistrationProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "What We'll Need",
          style: context.medium18.copyWith(
            color: context.colors.vpTextColor,
          ),
        ),
        const Gap(16),
        RiderCredentialCard(
          title: RiderCredentialType.driversLicense.title,
          subtitle: RiderCredentialType.driversLicense.subtitle,
          icon: PhosphorIcons.identificationCard(),
          isSelected: state.selectedCredentialType == RiderCredentialType.driversLicense,
          isUploaded: state.isDriversLicenseUploaded,
          onTap: () => notifier.selectCredential(RiderCredentialType.driversLicense),
        ),
        const Gap(12),
        RiderCredentialCard(
          title: RiderCredentialType.nationalId.title,
          subtitle: RiderCredentialType.nationalId.subtitle,
          icon: PhosphorIcons.users(),
          isSelected: state.selectedCredentialType == RiderCredentialType.nationalId,
          isUploaded: state.isNationalIdUploaded,
          onTap: () => notifier.selectCredential(RiderCredentialType.nationalId),
        ),
      ],
    );
  }
}
