# Pagination and Scroll Loading

- Use `PaginatedListMixin` for notifier-side pagination state and page loading.
- Use `PaginatedScrollMixin` in page widgets when pagination should load
  automatically as the user scrolls near the bottom.
- Page scaffolds should reuse the feature-level repository when it exists;
  pagination itself does not create a repo of its own, and standalone paginated
  notifiers should compile cleanly until a repo is bootstrapped later.
- Keep the notifier responsible for fetching and merging pages, and keep the
  widget responsible for triggering `loadMore()` when scroll position demands
  it.
- Wire the mixin controller into the scrolling widget, typically a `ListView`,
  `CustomScrollView`, or similar scrollable surface.
- Use the scroll controller threshold to trigger the next page before the user
  reaches the absolute bottom, so loading feels natural and does not stall.
- Prefer a single reusable scroll controller mixin over duplicating listener
  logic in every paginated page.
- When building a paginated screen, check:
  - `isLoading`
  - `isLoadingMore`
  - `meta?.hasMore`
  - the scroll threshold in the widget mixin
- Use a refresh action to reset the list and reload page one, and let the scroll
  mixin fetch subsequent pages automatically.
- Prefer a loading footer or inline loading indicator for automatic pagination;
  only add an explicit "load more" button if the interaction design requires it.

## Typical Shape

- The page owns the scroll controller and decides when the user is close enough
  to the bottom to trigger more data.
- The notifier owns fetching, merging, and exposing `isLoadingMore`,
  `hasMore`, and `refresh()`.
- The repository owns the actual fetch call and returns the next page payload.

## Common Scenarios

- `samdev scaffold page --feature feed --name browse --with-notifier --paginated`
  should create a paginated page and a notifier that can fetch and merge pages.
- If the feature repo already exists, the notifier should call it.
- If the repo does not exist yet, the notifier should stay standalone and
  compile-safe so the page can still be scaffolded immediately.
- If the screen is paginated but the UX also needs manual refresh, expose a
  refresh action that resets the page and scroll state.

## Pagination Rules

- Trigger the next page before the absolute bottom so the list feels smooth.
- Keep the loading footer small and consistent.
- Do not create a separate repo just because the screen is paginated.
- Reuse the same mixins and loading state semantics across every paginated
  screen instead of inventing a new local pattern each time.
