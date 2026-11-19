import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class OtpTextField extends StatefulWidget {
  const OtpTextField({
    required this.controller,
    this.length = 4,
    this.onChanged,
    this.enabled = true,
    super.key,
  });

  final TextEditingController controller;
  final int length;
  final ValueChanged<String>? onChanged;
  final bool enabled;

  @override
  State<OtpTextField> createState() => _OtpTextFieldState();
}

class _OtpTextFieldState extends State<OtpTextField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChange)
      ..dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !widget.enabled,
      child: Opacity(
        opacity: widget.enabled ? 1.0 : 0.6,
        child: GestureDetector(
          onTap: () {
            if (!_focusNode.hasFocus) {
              _focusNode.requestFocus();
            }
          },
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Invisible TextField to handle keyboard input
              Opacity(
                opacity: 0,
                child: SizedBox(
                  width: 1,
                  height: 1,
                  child: TextField(
                    controller: widget.controller,
                    focusNode: _focusNode,
                    keyboardType: TextInputType.number,
                    enabled: widget.enabled,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(widget.length),
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    onChanged: (value) {
                      widget.onChanged?.call(value);
                      setState(() {});
                    },
                  ),
                ),
              ),
          // Row of styled boxes displaying code digits
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.length, (index) {
              final text = widget.controller.text;
              final char = text.length > index ? text[index] : '';
              final isCellFocused =
                  _isFocused &&
                  (text.length == index ||
                      (index == widget.length - 1 &&
                          text.length == widget.length));
              final hasText = char.isNotEmpty;

              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                width: 55,
                height: 60,
                decoration: BoxDecoration(
                  color: (isCellFocused || hasText)
                      ? context.colors.vpGreenLight
                      : context.colors.gray50,
                  borderRadius: BorderRadius.circular(12),
                  border: (isCellFocused || hasText)
                      ? Border.all(
                          color: context.colors.vpSecondary,
                        )
                      : null,
                ),
                child: Center(
                  child: Text(
                    char,
                    style: context.medium20.copyWith(
                      color: (isCellFocused || hasText)
                          ? context.colors.vpPrimary
                          : context.colors.vpTextColor,
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    ),
  ),
);
  }
}
