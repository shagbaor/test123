import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/unfocus_wrapper.dart';
import 'package:vorapicks/features/dashboard/models/filter_state.dart';
import 'package:vorapicks/features/dashboard/models/search_state.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/search_notifier.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/active_filter_chips.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/filter_bottom_sheet.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/recent_searches_section.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/search_empty_state.dart';
import 'package:vorapicks/features/dashboard/presentation/widgets/search_results_list.dart';

@RoutePage()
class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchProvider);
    final notifier = ref.read(searchProvider.notifier);
    final colors = context.colors;

    return UnfocusWrapper(
      child: Scaffold(
        backgroundColor: colors.vpWhite,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  16,
                  MediaQuery.of(context).padding.top + 12,
                  16,
                  0,
                ),
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: colors.vpWhite,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(
                      color: colors.vpStroke,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Gap(16),
                      Icon(
                        PhosphorIcons.magnifyingGlass(),
                        color: colors.vpMuteText,
                        size: 20,
                      ),
                      const Gap(8),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          focusNode: _focusNode,
                          style: context.regular14.copyWith(
                            fontSize: 15,
                            color: colors.vpTextColor,
                          ),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            filled: false,
                            hintText: 'Search products, farms...',
                            hintStyle: TextStyle(color: colors.vpMuteText),
                          ),
                          onChanged: notifier.updateQuery,
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          final result = await context
                              .showBottomSheetResult<FilterState>(
                                child: FilterBottomSheet(
                                  current: state.filterState,
                                ),
                              );
                          if (result != null) {
                            notifier.applyFilter(result);
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Icon(
                            PhosphorIcons.slidersHorizontal(),
                            color: colors.vpIconColor,
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(12),
              if (state.filterState.hasActiveFilters && state.hasSearched)
                const ActiveFilterChips(),
              Expanded(
                child: Builder(
                  builder: (context) {
                    if (!state.hasSearched && state.recentSearches.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    if (state.isLoading) {
                      return Center(
                        child: CircularProgressIndicator(color: colors.vpGreen),
                      );
                    }

                    if (!state.hasSearched && state.recentSearches.isNotEmpty) {
                      return const RecentSearchesSection();
                    }

                    if (state.hasSearched && state.results.isEmpty) {
                      return const SearchEmptyState();
                    }

                    return const SearchResultsList();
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
