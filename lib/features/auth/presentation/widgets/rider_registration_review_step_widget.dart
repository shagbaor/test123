import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/rider_registration_notifier.dart';

class RiderRegistrationReviewStepWidget extends ConsumerWidget {
  const RiderRegistrationReviewStepWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(riderRegistrationProvider);
    final notifier = ref.read(riderRegistrationProvider.notifier);
    final authNotif = ref.read(authNotifier.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Personal Details',
          style: context.semiBold16.copyWith(
            color: context.colors.vpTextColor,
          ),
        ),
        const Gap(12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.colors.vpWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: context.colors.vpStroke),
          ),
          child: Column(
            children: [
              _DetailRow(
                label: "Owner's Full Name",
                value: state.fullName.isNotEmpty ? state.fullName : 'Samuel Johnson',
              ),
              const Divider(height: 20),
              _DetailRow(
                label: 'Phone Number',
                value: state.phoneNumber.isNotEmpty ? state.phoneNumber : '+234 812 345 6789',
              ),
              const Divider(height: 20),
              _DetailRow(
                label: 'NIN Number',
                value: state.ninNumber.isNotEmpty ? state.ninNumber : '12345678901',
              ),
              const Divider(height: 20),
              _DetailRow(
                label: 'State & Area',
                value: '${state.state.isNotEmpty ? state.state : "Abia"}, ${state.city.isNotEmpty ? state.city : "Epe"}',
              ),
            ],
          ),
        ),
        const Gap(24),
        Text(
          'Attached Credentials',
          style: context.semiBold16.copyWith(
            color: context.colors.vpTextColor,
          ),
        ),
        const Gap(12),
        _CredentialSummaryTile(
          title: "Driver's License",
          fileName: state.driversLicenseName ?? 'drivers_license.pdf',
          isUploaded: state.isDriversLicenseUploaded,
        ),
        const Gap(10),
        _CredentialSummaryTile(
          title: 'National ID (NIN)',
          fileName: state.nationalIdName ?? 'national_id.pdf',
          isUploaded: state.isNationalIdUploaded,
        ),
        const Gap(32),
        AppButton(
          isLoading: state.isSubmitting,
          onPressed: () async {
            final success = await notifier.submitApplication();
            if (success && context.mounted) {
              await authNotif.selectRole(UserRole.rider);
              if (context.mounted) {
                AutoRouter.of(context).replaceAll([const HomeShellRoute()]);
              }
            }
          },
          backgroundColor: context.colors.vpGreen,
          text: 'Submit Application',
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: context.regular14.copyWith(
            color: context.colors.vpMuteText,
          ),
        ),
        Text(
          value,
          style: context.semiBold16.copyWith(
            color: context.colors.vpTextColor,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

class _CredentialSummaryTile extends StatelessWidget {
  const _CredentialSummaryTile({
    required this.title,
    required this.fileName,
    required this.isUploaded,
  });

  final String title;
  final String fileName;
  final bool isUploaded;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.vpStroke),
      ),
      child: Row(
        children: [
          Icon(
            PhosphorIcons.fileText(),
            color: context.colors.vpGreen,
            size: 20,
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.semiBold16.copyWith(
                    color: context.colors.vpTextColor,
                    fontSize: 14,
                  ),
                ),
                Text(
                  fileName,
                  style: context.regular12.copyWith(
                    color: context.colors.vpMuteText,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: context.colors.vpGreenLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Attached',
              style: context.semiBold16.copyWith(
                color: context.colors.vpGreen,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
