import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_bottom_sheet.dart';

class CountryCodeSelector extends StatelessWidget {
  const CountryCodeSelector({
    required this.countryCode,
    required this.onCountryChanged,
    super.key,
  });

  final String countryCode;
  final ValueChanged<String> onCountryChanged;

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: GestureDetector(
        onTap: () => _showCountryPicker(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              right: BorderSide(
                color: context.colors.vpStroke,
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                countryCode,
                style: context.regular14.copyWith(
                  color: context.colors.vpTextColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Gap(4),
              Icon(
                PhosphorIcons.caretDown(),
                size: 20,
                color: context.colors.vpIconColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCountryPicker(BuildContext context) {
    context.showBottomSheet(
      child: _CountryPickerSheet(
        currentCode: countryCode,
        onSelected: onCountryChanged,
      ),
    );
  }
}

class _CountryPickerSheet extends StatelessWidget {
  const _CountryPickerSheet({
    required this.currentCode,
    required this.onSelected,
  });

  final String currentCode;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final countries = [
      {'code': '+234', 'name': 'Nigeria', 'flag': '🇳🇬'},
      {'code': '+1', 'name': 'United States', 'flag': '🇺🇸'},
      {'code': '+44', 'name': 'United Kingdom', 'flag': '🇬🇧'},
      {'code': '+233', 'name': 'Ghana', 'flag': '🇬🇭'},
      {'code': '+254', 'name': 'Kenya', 'flag': '🇪'},
      {'code': '+27', 'name': 'South Africa', 'flag': '🇿🇦'},
    ];

    return AppBottomSheet(
      title: 'Select Country Code',
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: context.screenSize.height * 0.4,
        ),
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: countries.length,
          separatorBuilder: (_, _) => const Gap(8),
          itemBuilder: (context, index) {
            final country = countries[index];
            final isSelected = country['code'] == currentCode;
            return ListTile(
              onTap: () {
                onSelected(country['code']!);
                AutoRouter.of(context).pop();
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              tileColor: isSelected
                  ? context.colors.vpGreenLight
                  : Colors.transparent,
              leading: Text(
                country['flag']!,
                style: const TextStyle(fontSize: 24),
              ),
              title: Text(
                country['name']!,
                style: context.regular14.copyWith(
                  color: context.colors.vpTextColor,
                ),
              ),
              trailing: Text(
                country['code']!,
                style: context.regular14.copyWith(
                  color: context.colors.vpMuteText,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
