// lib/bloc/order/order_event.dart
import 'package:equatable/equatable.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object?> get props => [];
}

class LoadOrders extends OrderEvent {
  const LoadOrders();
}

class RefreshOrders extends OrderEvent {
  const RefreshOrders();
}

class PlaceOrder extends OrderEvent {
  final String note;

  const PlaceOrder({required this.note});

  @override
  List<Object?> get props => [note];
}

class FilterOrdersByStatus extends OrderEvent {
  final String status;

  const FilterOrdersByStatus(this.status);

  @override
  List<Object?> get props => [status];
}

class ClearOrderFilter extends OrderEvent {
  const ClearOrderFilter();
}