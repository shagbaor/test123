import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/auth/models/rider_credential_type.dart';
import 'package:vorapicks/features/auth/presentation/providers/rider_registration_notifier.dart';
import 'package:vorapicks/features/auth/presentation/widgets/rider_upload_dropzone.dart';

class RiderDocumentUploadStepWidget extends ConsumerWidget {
  const RiderDocumentUploadStepWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(riderRegistrationProvider);
    final notifier = ref.read(riderRegistrationProvider.notifier);

    final selectedType = state.selectedCredentialType ?? RiderCredentialType.driversLicense;
    final uploadedName = state.documentNameFor(selectedType);
    final isUploaded = state.isDocumentUploaded(selectedType);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload ${selectedType.title}',
          style: context.medium18.copyWith(
            color: context.colors.vpTextColor,
          ),
        ),
        const Gap(16),
        RiderUploadDropzone(
          documentTitle: selectedType.title,
          uploadedFileName: uploadedName,
          onTap: () {
            notifier.uploadDocument(
              type: selectedType,
              fileName: '${selectedType == RiderCredentialType.driversLicense ? "drivers_license" : "national_id"}.pdf',
              filePath: '/storage/documents/${selectedType.name}.pdf',
            );
          },
          onRemove: () {
            notifier.removeDocument(selectedType);
          },
        ),
        const Gap(32),
        AppButton(
          onPressed: isUploaded ? notifier.nextStep : null,
          backgroundColor: context.colors.vpGreen,
          text: 'Continue',
        ),
      ],
    );
  }
}
