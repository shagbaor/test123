import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/unfocus_wrapper.dart';
import 'package:vorapicks/features/orders/presentation/providers/personal_requests_notifier.dart';
import 'package:vorapicks/features/orders/presentation/sheets/add_suggestion_sheet.dart';
import 'package:vorapicks/features/orders/presentation/widgets/personal_request_customer_card.dart';
import 'package:vorapicks/features/orders/presentation/widgets/personal_request_details_card.dart';
import 'package:vorapicks/features/orders/presentation/widgets/personal_request_suggestion_card.dart';

@RoutePage()
class PersonalRequestDetailPage extends ConsumerWidget {
  const PersonalRequestDetailPage({
    required this.requestId,
    super.key,
  });

  final String requestId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(personalRequestsProvider);
    final notifier = ref.read(personalRequestsProvider.notifier);

    final request = state.requests.firstWhere(
      (r) => r.id == requestId,
      orElse: () => state.requests.first,
    );

    return UnfocusWrapper(
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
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
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  children: [
                    PersonalRequestCustomerCard(
                      customerName: request.customerName,
                      phoneNumber: request.phoneNumber,
                      customerAvatar: request.customerAvatar,
                    ),
                    const Gap(16),
                    PersonalRequestDetailsCard(
                      description: request.description,
                      budget: request.budget,
                      deadline: request.deadline,
                    ),
                    const Gap(16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: context.colors.vpWhite,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: context.colors.vpStroke),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Your Suggestions',
                                    style: context.semiBold16.copyWith(
                                      color: context.colors.vpTextColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const Gap(8),
                                  Text(
                                    '${request.suggestions.length}',
                                    style: context.semiBold16.copyWith(
                                      color: context.colors.vpGreen,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              InkWell(
                                onTap: () {
                                  context.showBottomSheet(
                                    child: AddSuggestionSheet(
                                      buyerName: request.customerName,
                                      onSuggestionAdded: ({
                                        required title,
                                        required price,
                                        required unit,
                                        required note,
                                      }) {
                                        notifier.addSuggestionToRequest(
                                          request.id,
                                          title: title,
                                          price: price,
                                          unit: unit,
                                          note: note,
                                        );
                                      },
                                    ),
                                  );
                                },
                                borderRadius: BorderRadius.circular(12),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        PhosphorIcons.plus(),
                                        size: 16,
                                        color: context.colors.vpGreen,
                                      ),
                                      const Gap(4),
                                      Text(
                                        'Add Item',
                                        style: context.semiBold16.copyWith(
                                          color: context.colors.vpGreen,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Gap(14),
                          if (request.suggestions.isEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: Center(
                                child: Text(
                                  'No suggestions added yet. Tap "+ Add Item" to recommend products from your farm.',
                                  style: context.regular12.copyWith(
                                    color: context.colors.vpMuteText,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            )
                          else
                            Column(
                              children: request.suggestions.map((suggestion) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: PersonalRequestSuggestionCard(
                                    item: suggestion,
                                    onDelete: () {
                                      notifier.removeSuggestionFromRequest(
                                        request.id,
                                        suggestion.id,
                                      );
                                    },
                                  ),
                                );
                              }).toList(),
                            ),
                        ],
                      ),
                    ),
                    const Gap(24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
