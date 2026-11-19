import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/base/paginated_scroll_mixin.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_text_field.dart';
import 'package:vorapicks/features/activity_feed/presentation/providers/activity_feed_notifier.dart';

@RoutePage()
class ActivityFeedPage extends ConsumerStatefulWidget {
  const ActivityFeedPage({super.key});

  @override
  ConsumerState<ActivityFeedPage> createState() => _ActivityFeedPageState();
}

class _ActivityFeedPageState extends ConsumerState<ActivityFeedPage>
    with PaginatedScrollMixin<ActivityFeedPage> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  bool get canLoadMore => ref.read(activityFeedProvider).meta?.hasMore ?? false;

  @override
  bool get isLoading => ref.read(activityFeedProvider).isLoading;

  @override
  bool get isLoadingMore => ref.read(activityFeedProvider).isLoadingMore;

  @override
  Future<void> loadMore() => ref.read(activityFeedProvider.notifier).loadMore();

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(activityFeedProvider);
    final notifier = ref.read(activityFeedProvider.notifier);

    if (_searchController.text != state.query) {
      _searchController.value = TextEditingValue(
        text: state.query,
        selection: TextSelection.collapsed(offset: state.query.length),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Activity feed')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            AppTextField(
              controller: _searchController,
              label: 'Search activities',
              hint: 'Filter the feed by title',
              prefix: Icon(
                PhosphorIcons.magnifyingGlass(),
                color: context.colorScheme.onSurfaceVariant,
              ),
              onChanged: notifier.search,
            ),
            const Gap(16),
            Expanded(
              child: ListView(
                controller: paginatedScrollController,
                children: [
                  for (final item in state.items)
                    Card(
                      child: ListTile(
                        title: Text(item.title, style: context.regular14),
                        subtitle: Text(
                          item.description,
                          style: context.regular12.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  if (state.isLoading)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  if (state.isLoadingMore)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  if (!state.isLoading && state.items.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        'No activities match the current query.',
                        style: context.regular12.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const Gap(12),
            AppButton.secondary(
              onPressed: state.isLoading ? null : notifier.refresh,
              text: 'Refresh',
            ),
          ],
        ),
      ),
    );
  }
}
