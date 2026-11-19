import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/restaurants/presentation/providers/restaurants_notifier.dart';
import 'package:vorapicks/features/restaurants/presentation/widgets/restaurant_content.dart';
import 'package:vorapicks/features/restaurants/presentation/widgets/restaurant_loading_skeleton.dart';

@RoutePage()
class RestaurantsPage extends ConsumerStatefulWidget {
  const RestaurantsPage({
    @PathParam('restaurantid') required this.restaurantid,
    super.key,
  });

  final String restaurantid;

  @override
  ConsumerState<RestaurantsPage> createState() => _RestaurantsPageState();
}

class _RestaurantsPageState extends ConsumerState<RestaurantsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final notifier = ref.read(
        restaurantsProvider(widget.restaurantid).notifier,
      );
      if (ref.read(restaurantsProvider(widget.restaurantid)).restaurant ==
          null) {
        notifier.loadRestaurant();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(restaurantsProvider(widget.restaurantid));

    return Scaffold(
      backgroundColor: context.colors.vpWhite,
      body: state.isLoading && state.restaurant == null
          ? const RestaurantLoadingSkeleton()
          : state.error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Text(
                      state.error!,
                      style: context.regular14.copyWith(
                        color: context.colors.vpRed,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : state.restaurant == null
                  ? const Center(child: Text('Restaurant not found'))
                  : RestaurantContent(restaurantId: widget.restaurantid),
    );
  }
}
