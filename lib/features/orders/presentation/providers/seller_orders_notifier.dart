import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/features/orders/presentation/widgets/seller_order_card.dart';
import 'package:vorapicks/gen/assets.gen.dart';

enum SellerOrderStatus {
  newOrder,
  inProgress,
  ready,
  completed,
  declined,
}

class SellerOrderData {
  const SellerOrderData({
    required this.orderId,
    required this.time,
    required this.status,
    required this.customerName,
    required this.customerLocation,
    required this.items,
    required this.totalAmount,
    this.customerId,
    this.customerAvatar,
  });

  final String orderId;
  final String time;
  final SellerOrderStatus status;
  final String customerName;
  final String customerLocation;
  final String? customerId;
  final String? customerAvatar;
  final List<SellerOrderItem> items;

  bool get isAccepted =>
      status == SellerOrderStatus.inProgress ||
      status == SellerOrderStatus.ready ||
      status == SellerOrderStatus.completed;
  final String totalAmount;

  String get statusDisplayLabel {
    switch (status) {
      case SellerOrderStatus.newOrder:
        return 'New Request';
      case SellerOrderStatus.inProgress:
        return 'In Progress';
      case SellerOrderStatus.ready:
        return 'Ready for Pickup';
      case SellerOrderStatus.completed:
        return 'Completed';
      case SellerOrderStatus.declined:
        return 'Declined';
    }
  }

  SellerOrderData copyWith({
    String? orderId,
    String? time,
    SellerOrderStatus? status,
    String? customerName,
    String? customerLocation,
    String? customerId,
    String? customerAvatar,
    List<SellerOrderItem>? items,
    String? totalAmount,
  }) {
    return SellerOrderData(
      orderId: orderId ?? this.orderId,
      time: time ?? this.time,
      status: status ?? this.status,
      customerName: customerName ?? this.customerName,
      customerLocation: customerLocation ?? this.customerLocation,
      customerId: customerId ?? this.customerId,
      customerAvatar: customerAvatar ?? this.customerAvatar,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
    );
  }
}

class SellerOrdersState {
  const SellerOrdersState({
    this.orders = const [],
    this.activeFilter = 'new',
  });

  final List<SellerOrderData> orders;
  final String activeFilter;

  int get newCount =>
      orders.where((o) => o.status == SellerOrderStatus.newOrder).length;
  int get inProgressCount =>
      orders.where((o) => o.status == SellerOrderStatus.inProgress).length;
  int get readyCount =>
      orders.where((o) => o.status == SellerOrderStatus.ready).length;
  int get completedCount =>
      orders.where((o) => o.status == SellerOrderStatus.completed).length;

  List<SellerOrderData> get filteredOrders {
    switch (activeFilter) {
      case 'new':
        return orders
            .where(
              (o) =>
                  o.status == SellerOrderStatus.newOrder ||
                  o.status == SellerOrderStatus.declined,
            )
            .toList();
      case 'in_progress':
        return orders
            .where((o) => o.status == SellerOrderStatus.inProgress)
            .toList();
      case 'ready':
        return orders
            .where((o) => o.status == SellerOrderStatus.ready)
            .toList();
      case 'completed':
        return orders
            .where((o) => o.status == SellerOrderStatus.completed)
            .toList();
      default:
        return orders;
    }
  }

  SellerOrdersState copyWith({
    List<SellerOrderData>? orders,
    String? activeFilter,
  }) {
    return SellerOrdersState(
      orders: orders ?? this.orders,
      activeFilter: activeFilter ?? this.activeFilter,
    );
  }
}

final StateNotifierProvider<SellerOrdersNotifier, SellerOrdersState>
sellerOrdersProvider =
    StateNotifierProvider<SellerOrdersNotifier, SellerOrdersState>((ref) {
      return SellerOrdersNotifier();
    });

class SellerOrdersNotifier extends StateNotifier<SellerOrdersState> {
  SellerOrdersNotifier() : super(const SellerOrdersState()) {
    _initMockOrders();
  }

  void _initMockOrders() {
    final mockList = [
      SellerOrderData(
        orderId: 'ORD-0391',
        time: '09:15 AM',
        status: SellerOrderStatus.newOrder,
        customerName: 'Chinedu Okeke',
        customerLocation: 'Victoria Island, Lagos',
        customerId: 'buyer_chinedu_okeke',
        customerAvatar: Assets.images.avatar.path,
        items: [
          SellerOrderItem(
            title: 'Fresh Tomatoes',
            quantity: 5,
            unit: 'kg',
            price: '7,500.00',
            imageAsset: Assets.images.tomato1.path,
          ),
          SellerOrderItem(
            title: 'Bell Peppers',
            quantity: 3,
            unit: 'kg',
            price: '5,400.00',
            imageAsset: Assets.images.fromFarm.path,
          ),
        ],
        totalAmount: '12,900.00',
      ),
      SellerOrderData(
        orderId: 'ORD-0392',
        time: '08:50 AM',
        status: SellerOrderStatus.newOrder,
        customerName: 'Amina Bello',
        customerLocation: 'Ikeja, Lagos',
        customerId: 'buyer_amina_bello',
        customerAvatar: Assets.images.avatar.path,
        items: [
          SellerOrderItem(
            title: 'Spinach Bundle',
            quantity: 2,
            unit: 'bundle',
            price: '3,200.00',
            imageAsset: Assets.images.tomato2.path,
          ),
        ],
        totalAmount: '3,200.00',
      ),
      SellerOrderData(
        orderId: 'ORD-0389',
        time: '08:30 AM',
        status: SellerOrderStatus.inProgress,
        customerName: 'Fatima Aliyu',
        customerLocation: 'Ikoyi, Lagos',
        customerId: 'buyer_fatima_aliyu',
        customerAvatar: Assets.images.avatar.path,
        items: [
          SellerOrderItem(
            title: 'Spinach Bundle',
            quantity: 4,
            unit: 'bundle',
            price: '7,500.00',
            imageAsset: Assets.images.tomato1.path,
          ),
          SellerOrderItem(
            title: 'Fresh Basil',
            quantity: 2,
            unit: 'bunch',
            price: '1,800.00',
            imageAsset: Assets.images.fromFarm.path,
          ),
        ],
        totalAmount: '9,300.00',
      ),
      SellerOrderData(
        orderId: 'ORD-0386',
        time: '07:55 AM',
        status: SellerOrderStatus.inProgress,
        customerName: 'Tunde Adeyemi',
        customerLocation: 'Yaba, Lagos',
        customerId: 'buyer_tunde_adeyemi',
        customerAvatar: Assets.images.avatar.path,
        items: [
          SellerOrderItem(
            title: 'Organic Carrots',
            quantity: 3,
            unit: 'kg',
            price: '5,600.00',
            imageAsset: Assets.images.tomato3.path,
          ),
        ],
        totalAmount: '5,600.00',
      ),
      SellerOrderData(
        orderId: 'ORD-0382',
        time: '07:10 AM',
        status: SellerOrderStatus.ready,
        customerName: 'Emeka Nnamdi',
        customerLocation: 'Lekki Phase 1, Lagos',
        customerId: 'buyer_emeka_nnamdi',
        customerAvatar: Assets.images.avatar.path,
        items: [
          SellerOrderItem(
            title: 'Sweet Potatoes',
            quantity: 4,
            unit: 'kg',
            price: '8,400.00',
            imageAsset: Assets.images.fromFarm.path,
          ),
        ],
        totalAmount: '8,400.00',
      ),
      SellerOrderData(
        orderId: 'ORD-0378',
        time: 'Yesterday',
        status: SellerOrderStatus.completed,
        customerName: 'Grace Danjuma',
        customerLocation: 'Surulere, Lagos',
        customerId: 'buyer_grace_danjuma',
        customerAvatar: Assets.images.avatar.path,
        items: [
          SellerOrderItem(
            title: 'Fresh Strawberries',
            quantity: 2,
            unit: 'pack',
            price: '6,400.00',
            imageAsset: Assets.images.tomato1.path,
          ),
        ],
        totalAmount: '6,400.00',
      ),
    ];

    state = state.copyWith(orders: mockList);
  }

  void setFilter(String filter) {
    state = state.copyWith(activeFilter: filter);
  }

  void acceptOrder(String orderId) {
    state = state.copyWith(
      orders: state.orders.map((order) {
        if (order.orderId == orderId) {
          return order.copyWith(status: SellerOrderStatus.inProgress);
        }
        return order;
      }).toList(),
    );
  }

  void declineOrder(String orderId) {
    state = state.copyWith(
      orders: state.orders.map((order) {
        if (order.orderId == orderId) {
          return order.copyWith(status: SellerOrderStatus.declined);
        }
        return order;
      }).toList(),
    );
  }

  void markAsReady(String orderId) {
    state = state.copyWith(
      orders: state.orders.map((order) {
        if (order.orderId == orderId) {
          return order.copyWith(status: SellerOrderStatus.ready);
        }
        return order;
      }).toList(),
    );
  }
}
