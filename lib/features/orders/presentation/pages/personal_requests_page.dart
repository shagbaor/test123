import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/unfocus_wrapper.dart';
import 'package:vorapicks/features/orders/presentation/providers/personal_requests_notifier.dart';
import 'package:vorapicks/features/orders/presentation/widgets/personal_request_card.dart';

@RoutePage()
class PersonalRequestsPage extends ConsumerWidget {
  const PersonalRequestsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(personalRequestsProvider);
    final notifier = ref.read(personalRequestsProvider.notifier);

    return UnfocusWrapper(
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: () => Navigator.of(context).maybePop(),
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: context.colors.vpInputBg,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              PhosphorIcons.arrowLeft(),
                              size: 20,
                              color: context.colors.vpTextColor,
                            ),
                          ),
                        ),
                        const Gap(14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Personal Shopping',
                              style: context.semiBold24.copyWith(
                                color: context.colors.vpTextColor,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '1 new request need your attention',
                              style: context.regular12.copyWith(
                                color: context.colors.vpMuteText,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Gap(16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _FilterPill(
                            label: 'All',
                            isSelected: state.filter == 'all',
                            onTap: () => notifier.setFilter('all'),
                          ),
                          const Gap(10),
                          _FilterPill(
                            label: 'Pending',
                            isSelected: state.filter == 'pending',
                            onTap: () => notifier.setFilter('pending'),
                          ),
                          const Gap(10),
                          _FilterPill(
                            label: 'Sent to Buyer',
                            isSelected: state.filter == 'sent to buyer',
                            onTap: () => notifier.setFilter('sent to buyer'),
                          ),
                          const Gap(10),
                          _FilterPill(
                            label: 'Approved',
                            isSelected: state.filter == 'approved',
                            onTap: () => notifier.setFilter('approved'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  itemCount: state.filteredRequests.length,
                  separatorBuilder: (_, _) => const Gap(16),
                  itemBuilder: (context, index) {
                    final item = state.filteredRequests[index];
                    return PersonalRequestCard(
                      customerName: item.customerName,
                      timeAgo: item.timeAgo,
                      status: item.status,
                      description: item.description,
                      budget: item.budget,
                      deadline: item.deadline,
                      customerAvatar: item.customerAvatar,
                      suggestionsCount: item.suggestionsCount,
                      onTap: () {
                        context.router.push(
                          PersonalRequestDetailRoute(requestId: item.id),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? context.colors.vpGreen : context.colors.vpInputBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: context.semiBold16.copyWith(
            color: isSelected ? context.colors.vpWhite : context.colors.vpMuteText,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
