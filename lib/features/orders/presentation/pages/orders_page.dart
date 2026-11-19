import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/orders/presentation/providers/orders_notifier.dart';
import 'package:vorapicks/features/orders/presentation/widgets/order_placed_content.dart';

@RoutePage()
class OrdersPage extends ConsumerStatefulWidget {
  const OrdersPage({@PathParam('orderid') required this.orderId, super.key});

  final String orderId;

  @override
  ConsumerState<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends ConsumerState<OrdersPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(ordersProvider.notifier).loadOrder(widget.orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ordersProvider);

    ref.listen<bool>(
      ordersProvider.select((s) => s.shouldRedirect),
      (prev, next) {
        if (next) {
          context.router.replaceAll([const HomeShellRoute()]);
        }
      },
    );

    if (state.result != null && !state.isRedirecting && !state.isLoading) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(ordersProvider.notifier).startRedirectTimer();
      });
    }

    final result = state.result;

    return Scaffold(
      backgroundColor: context.colors.vpWhite,
      body: SafeArea(
        child: state.isLoading && result == null
            ? Center(
                child: CircularProgressIndicator(color: context.colors.vpGreen),
              )
            : state.error != null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        state.error!,
                        style: context.regular14.copyWith(color: context.colors.vpRed),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : result == null
                    ? Center(
                        child: CircularProgressIndicator(color: context.colors.vpGreen),
                      )
                    : OrderPlacedContent(
                        result: result,
                        isRedirecting: state.isRedirecting,
                      ),
      ),
    );
  }
}
