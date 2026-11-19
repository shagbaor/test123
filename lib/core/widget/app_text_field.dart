import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    required this.controller,
    super.key,
    this.title,
    this.isRequired = false,
    this.hint,
    this.label,
    this.helperText,
    this.errorText,
    this.isPassword = false,
    this.isDisabled = false,
    this.prefix,
    this.suffix,
    this.onChanged,
    this.onFieldSubmitted,
    this.validator,
    this.maxLines = 1,
    this.minLines,
    this.autofillHints,
    this.keyboardType,
    this.inputFormatters,
    this.focusNode,
    this.textInputAction,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderRadius,
    this.borderWidth,
    this.contentPadding,
    this.textStyle,
    this.height,
  });

  final TextEditingController controller;
  final String? title;
  final bool isRequired;
  final String? hint;
  final String? label;
  final String? helperText;
  final String? errorText;
  final bool isPassword;
  final bool isDisabled;
  final Widget? prefix;
  final Widget? suffix;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final String? Function(String?)? validator;
  final int maxLines;
  final int? minLines;
  final Iterable<String>? autofillHints;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final double? borderRadius;
  final double? borderWidth;
  final EdgeInsetsGeometry? contentPadding;
  final TextStyle? textStyle;
  final double? height;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _isObscured = true;

  String? get _displayTitle => widget.title ?? widget.label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_displayTitle != null) ...[
          RichText(
            text: TextSpan(
              style: context.regular14.copyWith(
                color: context.colors.vpTextColor,
              ),
              children: [
                TextSpan(text: _displayTitle),
                if (widget.isRequired)
                  TextSpan(
                    text: ' *',
                    style: TextStyle(color: context.colors.vpTextColor),
                  ),
              ],
            ),
          ),
          const Gap(8),
        ],
        SizedBox(
          height: widget.height,
          child: TextFormField(
            controller: widget.controller,
            enabled: !widget.isDisabled,
            focusNode: widget.focusNode,
            onChanged: widget.onChanged,
            onFieldSubmitted: widget.onFieldSubmitted,
            validator: widget.validator,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            maxLines: widget.isPassword ? 1 : widget.maxLines,
            minLines: widget.minLines,
            autofillHints: widget.autofillHints,
            keyboardType: widget.keyboardType,
            inputFormatters: widget.inputFormatters,
            textInputAction: widget.textInputAction,
            obscureText: widget.isPassword && _isObscured,
            style:
                widget.textStyle ??
                (widget.isDisabled
                    ? context.regular14.copyWith(
                        color: context.colors.vpMuteText,
                      )
                    : context.regular14.copyWith(
                        color: context.colors.vpTextColor,
                      )),
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: context.regular14.copyWith(
                color: context.colors.vpMuteText,
              ),
              helperText: widget.helperText,
              errorText: widget.errorText,
              filled: true,
              fillColor:
                  widget.fillColor ??
                  (widget.isDisabled
                      ? context.colors.vpLightGrey.withValues(alpha: 0.5)
                      : context.colors.vpLightGrey),
              contentPadding:
                  widget.contentPadding ??
                  const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
                borderSide: BorderSide(
                  color: widget.borderColor ?? Colors.transparent,
                  width: widget.borderWidth ?? 0,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
                borderSide: BorderSide(
                  color: widget.borderColor ?? Colors.transparent,
                  width: widget.borderWidth ?? 0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
                borderSide: BorderSide(
                  color: widget.focusedBorderColor ?? context.colors.vpGreen,
                  width: widget.borderWidth ?? .7,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
                borderSide: BorderSide(
                  color: widget.borderColor ?? context.colors.vpRed,
                  width: widget.borderWidth ?? 1,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
                borderSide: BorderSide(
                  color: widget.focusedBorderColor ?? context.colors.vpRed,
                  width: widget.borderWidth ?? 1.5,
                ),
              ),
              prefixIcon: widget.prefix == null
                  ? null
                  : Padding(
                      padding: const EdgeInsets.only(left: 14, right: 4),
                      child: widget.prefix,
                    ),
              prefixIconConstraints: const BoxConstraints(
                maxWidth: 40,
                maxHeight: 40,
              ),
              suffixIcon: widget.isPassword
                  ? IconButton(
                      onPressed: () {
                        setState(() {
                          _isObscured = !_isObscured;
                        });
                      },
                      icon: Icon(
                        _isObscured
                            ? PhosphorIcons.eye()
                            : PhosphorIcons.eyeSlash(),
                        color: context.colors.vpMuteText,
                      ),
                    )
                  : widget.suffix == null
                  ? null
                  : Padding(
                      padding: const EdgeInsets.only(left: 4, right: 14),
                      child: widget.suffix,
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
