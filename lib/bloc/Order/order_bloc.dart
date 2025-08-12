// lib/bloc/order/order_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import '../../Model/order_model.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final Box<OrderModel> _orderBox;

  OrderBloc()
      : _orderBox = Hive.box<OrderModel>('orders'),
        super(const OrderInitial()) {
    on<LoadOrders>(_onLoadOrders);
    on<RefreshOrders>(_onRefreshOrders);
    on<PlaceOrder>(_onPlaceOrder);
    on<FilterOrdersByStatus>(_onFilterOrdersByStatus);
    on<ClearOrderFilter>(_onClearOrderFilter);

    // Listen to Hive box changes
    _orderBox.listenable().addListener(() {
      add(const RefreshOrders());
    });
  }

  void _onLoadOrders(LoadOrders event, Emitter<OrderState> emit) {
    try {
      emit(const OrderLoading());
      final orders = _orderBox.values.toList().reversed.toList();
      emit(OrderLoaded(
        orders: orders,
        filteredOrders: orders,
      ));
    } catch (e) {
      emit(OrderError("Failed to load orders: ${e.toString()}"));
    }
  }

  void _onRefreshOrders(RefreshOrders event, Emitter<OrderState> emit) {
    try {
      final orders = _orderBox.values.toList().reversed.toList();

      if (state is OrderLoaded) {
        final currentState = state as OrderLoaded;
        List<OrderModel> filteredOrders = orders;

        // Apply current filter if exists
        if (currentState.currentFilter != null) {
          filteredOrders =
              _filterOrdersByStatus(orders, currentState.currentFilter!);
        }

        emit(currentState.copyWith(
          orders: orders,
          filteredOrders: filteredOrders,
        ));
      } else {
        emit(OrderLoaded(
          orders: orders,
          filteredOrders: orders,
        ));
      }
    } catch (e) {
      emit(OrderError("Failed to refresh orders: ${e.toString()}"));
    }
  }

  void _onPlaceOrder(PlaceOrder event, Emitter<OrderState> emit) async {
    try {
      emit(const OrderPlacing());

      final orderId = DateTime.now().millisecondsSinceEpoch.toString();
      final uid = FirebaseAuth.instance.currentUser!.uid;

      // Get user and shop data from Firestore
      final userDoc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();

      final userData = userDoc.data() ?? {};

      // Note: You'll need to pass cart items to this method
      // For now, I'm creating a placeholder
      final List<Map<String, dynamic>> items = []; // This should come from cart

      if (items.isEmpty) {
        emit(const OrderError("Cart is empty"));
        return;
      }

      final shopDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(items[0]['shopid'])
          .get();

      final shopData = shopDoc.data() ?? {};

      final total = items.fold<int>(
          0,
          (sum, item) =>
              sum + ((item['price'] as int) * (item['quantity'] as int)));

      // Create order in Firestore
      await FirebaseFirestore.instance.collection('orders').doc(orderId).set({
        'userName': userData['name'] ?? '',
        'userPhone': userData['phone'] ?? '',
        'shopName': items[0]['shopname'],
        'shopPhone': shopData['phone'] ?? '',
        'shopimage': items[0]['shopimage'],
        'userlocation': userData['location'] ?? '',
        'orderdAt': DateFormat('MMMM d, yyyy • h:mm a').format(DateTime.now()),
        'orderid': orderId,
        'userid': uid,
        'shopid': items[0]['shopid'],
        'items': items,
        'total': total,
        'note': event.note,
        'dliveryid': null,
        "timestamps": {
          "orderedAt":
              '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
          "Preparing": null,
          "pickedAt": null,
          "deliveredAt": null,
        },
        "status": "pending",
        "shopStatus": "pending",
        "deliveryStatus": "waiting",
      });

      // Create available order
      await FirebaseFirestore.instance
          .collection('available_orders')
          .doc(orderId)
          .set({
        "shopId": items[0]['shopid'],
        "orderId": orderId,
        'customerlocation': userData['location'] ?? '',
        'shopname': items[0]['shopname'],
        "deliveryLocation": "GeoPoint(36.1922, 44.0105)",
        "shopLocation": "GeoPoint(36.1911, 44.0092)",
        "createdAt": DateTime.now().toIso8601String(),
        "total": total,
        "deliverycoast": 3000,
      });

      emit(OrderPlaced(orderId));

      // Refresh orders to show the new one
      add(const RefreshOrders());
    } catch (e) {
      emit(OrderError("Failed to place order: ${e.toString()}"));
    }
  }

  void _onFilterOrdersByStatus(
      FilterOrdersByStatus event, Emitter<OrderState> emit) {
    try {
      if (state is OrderLoaded) {
        final currentState = state as OrderLoaded;
        final filteredOrders =
            _filterOrdersByStatus(currentState.orders, event.status);

        emit(currentState.copyWith(
          filteredOrders: filteredOrders,
          currentFilter: event.status,
        ));
      }
    } catch (e) {
      emit(OrderError("Failed to filter orders: ${e.toString()}"));
    }
  }

  void _onClearOrderFilter(ClearOrderFilter event, Emitter<OrderState> emit) {
    try {
      if (state is OrderLoaded) {
        final currentState = state as OrderLoaded;
        emit(currentState.copyWith(
          filteredOrders: currentState.orders,
          currentFilter: null,
        ));
      }
    } catch (e) {
      emit(OrderError("Failed to clear filter: ${e.toString()}"));
    }
  }

  List<OrderModel> _filterOrdersByStatus(
      List<OrderModel> orders, String status) {
    return orders
        .where((order) => order.status.toLowerCase() == status.toLowerCase())
        .toList();
  }

  @override
  Future<void> close() {
    _orderBox.listenable().removeListener(() {});
    return super.close();
  }
}
