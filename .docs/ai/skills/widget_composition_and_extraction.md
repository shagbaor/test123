# Widget Composition and Extraction

This guide outlines the precise architectural standards for organizing, extracting, and inlining Flutter widgets within this codebase. Following these rules prevents file clutter, ensures clean segregation of concerns, and guarantees consistency across all page implementations.

---

## 1. Single Public Class Limit (CRITICAL)

- **One Public Class Per File**: A widget file must contain exactly one public widget class. 
- **NO Private Local Helper Widget Classes**: Do not declare private widget classes (e.g., classes starting with `_` like `class _RestaurantCard extends StatelessWidget` or `class _LoadingSkeleton extends StatelessWidget`) at the bottom of page or widget files. 
- **Rule Action**: 
  - If a component is simple and only used within a single page, write it **fully inline** directly within the parent widget's `build()` method using standard primitives.
  - If a component is complex, stateful, or reused, it must be extracted into a **separate dedicated file** in the feature's `widgets/` folder, containing exactly one public class.

---

## 2. Inlining vs. Extraction Heuristics

To decide whether a layout block should be written inline or extracted into a separate file, follow these line count and complexity heuristics:

### Write Inline when the block:
- **Is Presentational/Structural Glue**: The section is composed of simple layout widgets (`Row`, `Column`, `Padding`, `Container`, `Gap`, `Text`, `GestureDetector`) with straightforward styling.
- **Is Small in Code Size**: The layout implementation is typically less than **80 lines of code**. Examples include:
  - Standard page-level headers (e.g., greetings, titles, simple back-buttons).
  - Search bar input boxes.
  - Simple, single-use visual blocks (e.g., a simple coupon indicator or checkout fee row).
  - Centered loading progress indicators or simple text-based error screens.
- **Is Only Rendered Once**: The layout block is a unique, non-reusable container on that specific page.

### Extract into a Separate Public File when the block:
- **Exceeds Size Thresholds**: The layout code exceeds **80-100 lines of code** and would make the parent's `build()` method difficult to read.
- **Owns Complex Sub-Trees**: Renders scrollable widgets, grids, lists, or custom builders (e.g., `GridView.builder`, `ListView.separated`, complex form validation blocks).
- **Holds Feature State or Controller Logic**: Requires a stateful controller, scroll controllers, custom animation controllers, text editing controllers, or local state logic.
- **Requires Custom Timer/Asynchronous Loops**: Encapsulates ticking loops or periodic timers (e.g., countdowns on flash deals, active tracking views).
- **Is Reused**: The widget is rendered multiple times on the same page or across different pages.

---

## 3. Provider and State Watching (Direct Riverpod Access)

To avoid prop-drilling (passing state and callbacks deep down the widget tree) and prevent unnecessary re-renders of parent widgets:
- **Watch Providers Directly**: Extracted sub-widgets under the `widgets/` folder must watch Riverpod provider states directly. They should extend `ConsumerWidget` or `ConsumerStatefulWidget` and use `ref.watch(provider)` to query the specific slice of state they require.
- **Perform Actions Directly**: Call notifier methods directly inside the sub-widget (e.g., `ref.read(homeProvider.notifier).selectCategory(id)`) instead of requiring the parent to pass callback parameters down.
- **Only Pass Unique Entity Keys**: If a sub-widget renders a item from a list (e.g., a specific product in a grid), pass the unique item identifier (or the model itself if read-only) to the sub-widget, but let the sub-widget handle its own action dispatches (e.g., "Add to Cart") using Riverpod.

---

## 4. UI Design System & App Primitives

To maintain visual alignment and correct behavioral patterns across all screens:
- **Prefer App Primitives**: Never use raw Material/Flutter widgets when custom project-defined wrappers exist.
  - Use `AppButton` (and its `.secondary` or `.ghost` constructors) instead of `TextButton`, `ElevatedButton`, or `OutlinedButton`.
  - Use `AppTextField` instead of `TextField` or `TextFormField`.
  - Use `AppShimmer` and `ShimmerBox` instead of third-party loading frameworks or raw containers.
  - Use `UnfocusWrapper` instead of manually setting focus nodes or wrapping layouts in `GestureDetector` to dismiss keyboards.
  - Use `Gap` instead of `SizedBox` for margins and spacings.
- **Extend Rather Than Re-Implement**: If an app primitive lacks a styling modifier (e.g., a button needs a specific color or border), add an option or override property to the shared primitive rather than writing a raw ad-hoc widget.

---

## 5. Architectural Directory Layout

Ensure extracted widgets are structured in the correct feature folders:
```
lib/features/
  └── <feature_name>/
      ├── models/
      ├── repo/
      └── presentation/
          ├── pages/
          │   └── <page_name>_page.dart (Single public Page class; simple errors/skeleton inline)
          ├── providers/
          │   └── <feature_name>_notifier.dart
          └── widgets/
              ├── <extracted_widget_1>.dart (Single public class watching provider state)
              └── <extracted_widget_2>.dart (Single public class watching provider state)
```

---

## Code Examples

### A. Good Inline Layout (Simple Presentational Header)
```dart
class CatalogPage extends ConsumerWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Simple header layout written inline directly
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.router.maybePop(),
                    child: const Icon(Icons.arrow_back),
                  ),
                  const Gap(12),
                  Text('Item Details', style: context.semiBold20),
                ],
              ),
            ),
            const Expanded(child: CatalogProductDetailsContent()),
          ],
        ),
      ),
    );
  }
}
```

### B. Good Extracted Widget File (Under `presentation/widgets/`)
```dart
// File: lib/features/catalog/presentation/widgets/catalog_bottom_bar.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/catalog/presentation/providers/catalog_notifier.dart';

class CatalogBottomBar extends ConsumerWidget {
  const CatalogBottomBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watches the catalog state directly
    final state = ref.watch(catalogProvider);

    return Container(
      padding: const EdgeInsets.all(16),
      child: AppButton(
        text: 'Add to Cart (${state.price.formatted})',
        onPressed: () => ref.read(catalogProvider.notifier).addToCart(),
      ),
    );
  }
}
```

<!-- samdev migrate start: skills/widget_composition_and_extraction.md -->
## Samdev template additions

- Source: `templates/ai/skills/widget_composition_and_extraction.md`
- Managed by `samdev ai migrate`; this block is regenerated from the template docs and preserves the existing project content outside the block.

## Absolute Rules

- **No private helper methods that return widgets.** Never write
  `_buildHeader()`, `_buildList()`, `_buildCard()`, or any `Widget
  _buildSomething()` method. Extract into a named widget class instead.
- **One public class per file.** Do not define private `_Foo` widget classes at
  the bottom of a page file. Each widget gets its own file in the feature's
  `presentation/widgets/` folder.
- **Direct Riverpod access in extracted widgets.** Sub-widgets extend
  `ConsumerWidget` or `ConsumerStatefulWidget` and call `ref.watch()` and
  `ref.read(provider.notifier).method()` themselves. Do NOT pass notifiers,
  state objects, or action callbacks down through constructors.
- **Only pass entity identifiers down.** If a sub-widget renders a list item,
  pass the item's unique id (or the item itself). Let the sub-widget dispatch
  its own actions via Riverpod.

## Inline vs Extract Threshold

**Primarily: extract only for reusability or genuine complexity.** Never
extract a widget that is used once and under ~40 lines — it adds a file
indirection with zero benefit.

Inline a block when:
- It is under ~40 lines and simple, especially when used only once.
- It is a one-off layout wrapper (`Row`, `Column`, `Padding`, `SizedBox`).
- It is a short builder callback inside `ListView.builder`, `map()`, or
  `List.generate` — even if it renders a Card or a small tile. Writing
  15 lines inline inside a list iteration is perfectly fine.
- Extracting it would create a name more confusing than the code itself.

**Bad extraction example** (do NOT do this):
// ❌ BAD: 15-line single-use widget extracted for no reason
return ListView.builder(
  itemBuilder: (_, i) => const ProductTile(itemId: items[i].id),
// Now you have ProductTile in another file — used ONCE — just to render 15 lines.

// ✅ GOOD: keep it inline
return ListView.builder(
  itemBuilder: (_, i) => Card(
    child: ListTile(
      leading: Avatar(url: items[i].imageUrl),
      title: Text(items[i].name),

Extract to a separate file when:
- The block exceeds ~80 lines.
- It is genuinely reused in two or more places.
- It owns complex sub-trees (`GridView.builder`, multi-field forms, steppers).
- It holds stateful controllers (`ScrollController`, `AnimationController`,
  `TextEditingController`).
- It requires custom async loops or lifecycle management.

## Promotion Path

1. Start local in the feature's `presentation/widgets/` folder.
2. Promote to `lib/core/widget/` only when another feature imports it.

## Do Not Over-Extract

- Do not turn every `Text`, `Gap`, or `Padding` into a separate widget.
- Do not fragment a screen into 30 tiny widget files when the page reads fine
  as 5 meaningful sections.
- Keep the page's orchestration visible. Move only the meaningful chunks out.

## Good Example

// home_page.dart — clean composition, no private build methods
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

    final authState = ref.watch(appAuthStateProvider);

            const HomeHeader(),          // ConsumerWidget, reads its own providers
            const Gap(16),
            const TransactionList(),     // ConsumerWidget, watches transactionProvider
            const Gap(24),
            if (authState.hasValue) const QuickActions(),

// home_header.dart — owns its own provider access
class HomeHeader extends ConsumerWidget {
  const HomeHeader({super.key});

    final user = ref.watch(currentUserProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
          Text(user?.name ?? 'Guest', style: context.text.h1),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => ref.read(routerProvider).push(const SettingsRoute()),

// transaction_list.dart — reads provider, handles its own actions
class TransactionList extends ConsumerWidget {
  const TransactionList({super.key});

    final transactions = ref.watch(transactionsProvider);

    return transactions.when(
      loading: () => const ShimmerList(),
      error: (e, _) => ErrorCard(message: e.toString()),
      data: (items) => ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        itemBuilder: (_, i) => TransactionTile(itemId: items[i].id),

## Bad Example

// AVOID: private build methods and everything in one 300-line build()
class HomePage extends ConsumerWidget {
  Widget _buildHeader(User? user) => ...    // ❌ NO private widget methods
  Widget _buildList(List<Tx> items) => ...  // ❌ extract as TransactionList
  Widget _buildCard(Tx item) => ...         // ❌ extract as TransactionTile

    // 300 lines of nested conditionals, callbacks, and widget trees

## Layout Choice: Column vs ListView vs ListView.builder

Picking the right scrolling container matters as much as widget decomposition:

| Situation | Use |
|---|---|
| Static content, fixed children | `Column` (or `Column` inside `SingleChildScrollView` if scrollable) |
| Dynamic list from provider data | `ListView.builder` (lazy, performant) |
| Small known set of items (3-10), needs scrollability | `SingleChildScrollView` + `Column` |
| Endless scroll / load-more | `Expanded` + `ListView.builder` with `controller` from `PaginatedScrollMixin` |
| Non-scrollable grid of items | `Column` + `Wrap` or `GridView` (non-scrollable) |

**Never** use `ListView(children: [...])` as a drop-in replacement for
`Column` just to get scrollability. Prefer `SingleChildScrollView` +
`Column` for static but scrollable content.

## Rules Summary

- No private widget-returning methods. Ever.
- One public widget class per file.
- Extracted widgets are `ConsumerWidget`s that access Riverpod directly.
- Only entity ids or entities flow down through constructors.
- Inline < 80 lines. Extract > 80–100 lines or complex sub-trees.
- Start in `presentation/widgets/`. Promote to `core/widget/` only on reuse.

<!-- samdev migrate end: skills/widget_composition_and_extraction.md -->
