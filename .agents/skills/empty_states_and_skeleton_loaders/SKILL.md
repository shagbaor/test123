---
name: empty_states_and_skeleton_loaders
title: Empty States & Skeleton Loaders
description: How to standardise visual fallbacks using AppShimmer and EmptyStateWidget.
---

# Empty States & Skeleton Loaders

Standardizing how an application looks while loading or when data is missing drastically improves user experience. Use these patterns when scaffolding list views or data-heavy pages.

## Skeleton Loaders (`AppShimmer`)

Use the `shimmer` package to create smooth, gradient-based loading skeletons that respect the app's theme.

### Implementation

Create `lib/core/widget/app_shimmer.dart`:

```dart
class AppShimmer extends StatelessWidget {
  const AppShimmer({required this.child, this.enabled = true, super.key});
  
  final Widget child;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;

    return Shimmer.fromColors(
      baseColor: context.colors.lineSoft.withAlpha(100),
      highlightColor: context.colors.cardSurface,
      child: child,
    );
  }
}

class ShimmerBox extends StatelessWidget {
  const ShimmerBox({required this.width, required this.height, this.borderRadius = 8, super.key});
  
  // ... container with white background (to be painted over by AppShimmer)
}
```

### Usage

Wrap complex components or lists in `AppShimmer` when `isLoading` is true.

## Empty States (`EmptyStateWidget`)

Create `lib/core/widget/empty_state_widget.dart`:

```dart
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    this.icon,
    this.title = 'No Data Available',
    this.subtitle = 'There is currently no data to display.',
  });
  // ... Column with Icon, Title, and Subtitle
}
```

### Usage

Render this widget inside a list view's `SliverFillRemaining` or as a fallback when the data list is empty and the state is not loading.
