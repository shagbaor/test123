import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

enum RiderStepStatus { completed, active, upcoming }

class RiderDeliveryStepTile extends StatelessWidget {
  const RiderDeliveryStepTile({
    required this.title,
    required this.status,
    required this.isLast,
    this.subtitle,
    super.key,
  });

  final String title;
  final String? subtitle;
  final RiderStepStatus status;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final isCompleted = status == RiderStepStatus.completed;
    final isActive = status == RiderStepStatus.active;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Timeline Graphics
          Column(
            children: [
              if (isCompleted)
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFF28A37B),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      PhosphorIcons.check(PhosphorIconsStyle.bold),
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                )
              else if (isActive)
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFF97316),
                      width: 2.5,
                    ),
                  ),
                  child: Center(
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF97316),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                )
              else
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF3F4F6),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFFD1D5DB),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: isCompleted
                        ? const Color(0xFF28A37B)
                        : const Color(0xFFE5E7EB),
                  ),
                ),
            ],
          ),
          const Gap(16),

          // Right Details Layout
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.semiBold16.copyWith(
                      fontSize: 15,
                      fontWeight:
                          isActive ? FontWeight.w700 : FontWeight.w600,
                      color: isCompleted || isActive
                          ? context.colors.vpTextColor
                          : const Color(0xFF9CA3AF),
                    ),
                  ),
                  if (subtitle != null) ...[
                    const Gap(2),
                    Text(
                      subtitle!,
                      style: context.regular12.copyWith(
                        fontSize: 13,
                        color: isActive
                            ? const Color(0xFFEA580C)
                            : const Color(0xFF9CA3AF),
                        fontWeight:
                            isActive ? FontWeight.w500 : FontWeight.w400,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
