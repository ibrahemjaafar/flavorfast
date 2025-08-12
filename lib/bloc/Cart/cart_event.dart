

// lib/bloc/cart/cart_event.dart
import 'package:equatable/equatable.dart';
import '../../../Model/card_item_model.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class AddItemToCart extends CartEvent {
  final CartItemModel item;

  const AddItemToCart(this.item);

  @override
  List<Object?> get props => [item];
}

class RemoveItemFromCart extends CartEvent {
  final CartItemModel item;

  const RemoveItemFromCart(this.item);

  @override
  List<Object?> get props => [item];
}

class UpdateItemQuantity extends CartEvent {
  final CartItemModel item;
  final int newQuantity;

  const UpdateItemQuantity(this.item, this.newQuantity);

  @override
  List<Object?> get props => [item, newQuantity];
}

class ClearCart extends CartEvent {
  const ClearCart();
}

class LoadCart extends CartEvent {
  const LoadCart();
}