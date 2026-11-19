import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/widget/unfocus_wrapper.dart';
import 'package:vorapicks/features/auth/presentation/providers/rider_registration_notifier.dart';
import 'package:vorapicks/features/auth/presentation/widgets/rider_credential_list_step_widget.dart';
import 'package:vorapicks/features/auth/presentation/widgets/rider_document_upload_step_widget.dart';
import 'package:vorapicks/features/auth/presentation/widgets/rider_personal_details_step_widget.dart';
import 'package:vorapicks/features/auth/presentation/widgets/rider_registration_review_step_widget.dart';
import 'package:vorapicks/features/auth/presentation/widgets/rider_step_header.dart';

@RoutePage()
class RiderRegistrationPage extends ConsumerWidget {
  const RiderRegistrationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(riderRegistrationProvider);

    final activeStepWidget = switch (state.currentStep) {
      1 => const RiderPersonalDetailsStepWidget(),
      2 => const RiderCredentialListStepWidget(),
      3 => const RiderDocumentUploadStepWidget(),
      _ => const RiderRegistrationReviewStepWidget(),
    };

    return UnfocusWrapper(
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const RiderStepHeader(),
                const Gap(28),
                activeStepWidget,
                const Gap(24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
