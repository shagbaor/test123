import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/auth/presentation/widgets/country_code_selector.dart';

class PhoneInputField extends StatelessWidget {
  const PhoneInputField({
    required this.controller,
    required this.countryCode,
    required this.onCountryChanged,
    super.key,
  });

  final TextEditingController controller;
  final String countryCode;
  final ValueChanged<String> onCountryChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Phone Number',
          style: context.medium16.copyWith(
            color: context.colors.vpTextColor,
          ),
        ),
        const Gap(8),
        Container(
          decoration: BoxDecoration(
            color: context.colors.vpInputBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              CountryCodeSelector(
                countryCode: countryCode,
                onCountryChanged: onCountryChanged,
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.phone,
                  style: context.regular14.copyWith(
                    color: context.colors.vpTextColor,
                  ),
                  decoration: InputDecoration(
                    hintText: 'xxxxxxxxxx',
                    hintStyle: context.regular14.copyWith(
                      color: context.colors.vpMuteText,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
