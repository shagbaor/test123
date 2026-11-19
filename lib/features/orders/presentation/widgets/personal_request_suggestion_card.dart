import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/orders/models/personal_requests_state.dart';
import 'package:vorapicks/gen/assets.gen.dart';

class PersonalRequestSuggestionCard extends StatelessWidget {
  const PersonalRequestSuggestionCard({
    required this.item,
    required this.onDelete,
    super.key,
  });

  final SuggestionItem item;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colors.vpInputBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 52,
              height: 52,
              child: Image.asset(
                item.imageAsset ?? Assets.images.fromFarm.path,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => ColoredBox(
                  color: context.colors.vpWhite,
                  child: Icon(
                    PhosphorIcons.plant(),
                    color: context.colors.vpGreen,
                  ),
                ),
              ),
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: context.semiBold16.copyWith(
                    color: context.colors.vpTextColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const Gap(3),
                Row(
                  children: [
                    Text(
                      item.price,
                      style: context.semiBold16.copyWith(
                        color: context.colors.vpGreen,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Gap(4),
                    Text(
                      item.unit,
                      style: context.regular12.copyWith(
                        color: context.colors.vpMuteText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                if (item.note.isNotEmpty) ...[
                  const Gap(2),
                  Text(
                    item.note,
                    style: context.regular12.copyWith(
                      color: context.colors.vpMuteText,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          const Gap(8),
          InkWell(
            onTap: onDelete,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: context.colors.vpRed.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                PhosphorIcons.x(),
                size: 16,
                color: context.colors.vpRed,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
