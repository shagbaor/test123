import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class SellerQuickActions extends StatelessWidget {
  const SellerQuickActions({
    super.key,
    this.onAddProduct,
    this.onAllOrders,
    this.onRequests,
    this.onAlerts,
  });

  final VoidCallback? onAddProduct;
  final VoidCallback? onAllOrders;
  final VoidCallback? onRequests;
  final VoidCallback? onAlerts;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: context.semiBold16.copyWith(
            color: context.colors.vpTextColor,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Gap(16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _QuickActionItem(
              label: 'Add Product',
              icon: PhosphorIcons.plus(),
              isPrimary: true,
              onTap: onAddProduct,
            ),
            _QuickActionItem(
              label: 'All Orders',
              icon: PhosphorIcons.receipt(),
              onTap: onAllOrders,
            ),
            _QuickActionItem(
              label: 'Requests',
              icon: PhosphorIcons.userList(),
              onTap: onRequests,
            ),
            _QuickActionItem(
              label: 'Alerts',
              icon: PhosphorIcons.bell(),
              onTap: onAlerts,
            ),
          ],
        ),
      ],
    );
  }
}

class _QuickActionItem extends StatelessWidget {
  const _QuickActionItem({
    required this.label,
    required this.icon,
    required this.onTap,
    this.isPrimary = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: isPrimary ? context.colors.vpGreen : context.colors.vpInputBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              size: 24,
              color: isPrimary ? context.colors.vpWhite : context.colors.vpIconColor,
            ),
          ),
          const Gap(8),
          Text(
            label,
            style: context.regular12.copyWith(
              color: context.colors.vpTextColor,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
