import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/features/cart/models/split_bill_state.dart';
import 'package:vorapicks/features/cart/presentation/providers/split_bill_notifier.dart';

class SplitPersonRow extends ConsumerStatefulWidget {
  const SplitPersonRow({
    required this.isInitiator,
    required this.name,
    required this.email,
    required this.amount,
    required this.percentage,
    required this.method,
    this.index,
    this.bgColor,
    this.textColor,
    super.key,
  });

  final bool isInitiator;
  final String name;
  final String email;
  final double amount;
  final double percentage;
  final SplitMethod method;
  final int? index;
  final Color? bgColor;
  final Color? textColor;

  @override
  ConsumerState<SplitPersonRow> createState() => _SplitPersonRowState();
}

class _SplitPersonRowState extends ConsumerState<SplitPersonRow> {
  late final TextEditingController _controller;
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    final initialText = widget.method == SplitMethod.custom
        ? widget.amount.toStringAsFixed(2)
        : widget.percentage.toStringAsFixed(1);
    _controller = TextEditingController(text: initialText);
  }

  @override
  void didUpdateWidget(covariant SplitPersonRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_focusNode.hasFocus) {
      final expectedText = widget.method == SplitMethod.custom
          ? widget.amount.toStringAsFixed(2)
          : widget.percentage.toStringAsFixed(1);
      if (double.tryParse(_controller.text) != double.tryParse(expectedText)) {
        _controller.text = expectedText;
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasInput = widget.method != SplitMethod.equal;
    final notifier = ref.read(splitBillDraftProvider.notifier);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colors.vpLightGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: widget.isInitiator
                ? context.colors.vpPrimary
                : (widget.bgColor ?? context.colors.vpLightGrey),
            child: Text(
              widget.isInitiator
                  ? 'Me'
                  : widget.name.substring(0, 1).toUpperCase(),
              style: context.semiBold16.copyWith(
                fontSize: 13,
                color: widget.isInitiator
                    ? context.colors.vpWhite
                    : (widget.textColor ?? context.colors.vpTextColor),
              ),
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${widget.name} ${widget.isInitiator ? '(You)' : ''}",
                  style: context.semiBold16.copyWith(fontSize: 14),
                ),
                Text(
                  widget.isInitiator ? 'Initiator' : widget.email,
                  style: context.regular12.copyWith(
                    color: context.colors.vpMuteText,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const Gap(10),
          if (hasInput)
            SizedBox(
              width: 76,
              height: 36,
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: context.regular14.copyWith(fontWeight: FontWeight.w600),
                decoration: InputDecoration(
                  prefixText: widget.method == SplitMethod.custom ? '₦' : null,
                  suffixText: widget.method == SplitMethod.percent ? '%' : null,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: context.colors.vpStroke),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: context.colors.vpStroke),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: context.colors.vpGreen),
                  ),
                ),
                onChanged: (val) {
                  final value = double.tryParse(val) ?? 0.0;
                  if (widget.isInitiator) {
                    if (widget.method == SplitMethod.custom) {
                      notifier.updateInitiatorAmount(value);
                    } else {
                      notifier.updateInitiatorPercentage(value);
                    }
                  } else if (widget.index != null) {
                    if (widget.method == SplitMethod.custom) {
                      notifier.updatePartnerAmount(widget.index!, value);
                    } else {
                      notifier.updatePartnerPercentage(widget.index!, value);
                    }
                  }
                },
              ),
            )
          else
            Text(
              widget.amount.naira,
              style: context.semiBold16.copyWith(fontSize: 14),
            ),
          if (!widget.isInitiator && widget.index != null) ...[
            const Gap(10),
            GestureDetector(
              onTap: () => notifier.removePartner(widget.index!),
              child: Icon(
                PhosphorIcons.x(),
                size: 16,
                color: context.colors.vpMuteText,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
