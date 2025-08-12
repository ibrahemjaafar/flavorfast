// lib/bloc/order/order_state.dart
import 'package:equatable/equatable.dart';
import '../../Model/order_model.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object?> get props => [];
}

class OrderInitial extends OrderState {
  const OrderInitial();
}

class OrderLoading extends OrderState {
  const OrderLoading();
}

class OrderLoaded extends OrderState {
  final List<OrderModel> orders;
  final List<OrderModel> filteredOrders;
  final String? currentFilter;

  const OrderLoaded({
    required this.orders,
    required this.filteredOrders,
    this.currentFilter,
  });

  @override
  List<Object?> get props => [orders, filteredOrders, currentFilter];

  OrderLoaded copyWith({
    List<OrderModel>? orders,
    List<OrderModel>? filteredOrders,
    String? currentFilter,
  }) {
    return OrderLoaded(
      orders: orders ?? this.orders,
      filteredOrders: filteredOrders ?? this.filteredOrders,
      currentFilter: currentFilter ?? this.currentFilter,
    );
  }
}

class OrderPlacing extends OrderState {
  const OrderPlacing();
}

class OrderPlaced extends OrderState {
  final String orderId;

  const OrderPlaced(this.orderId);

  @override
  List<Object?> get props => [orderId];
}

class OrderError extends OrderState {
  final String message;

  const OrderError(this.message);

  @override
  List<Object?> get props => [message];
}