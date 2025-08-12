// lib/bloc/cart/cart_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:flavorfast/Bloc/cart/cart_state.dart';
import '../../../Model/card_item_model.dart';
import 'cart_event.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  List<CartItemModel> _cartItems = [];

  CartBloc() : super(const CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddItemToCart>(_onAddItemToCart);
    on<RemoveItemFromCart>(_onRemoveItemFromCart);
    on<UpdateItemQuantity>(_onUpdateItemQuantity);
    on<ClearCart>(_onClearCart);
  }

  void _onLoadCart(LoadCart event, Emitter<CartState> emit) {
    emit(_createCartLoadedState());
  }

  void _onAddItemToCart(AddItemToCart event, Emitter<CartState> emit) {
    try {
      // Check if cart has items from different shop
      if (_cartItems.isNotEmpty && 
          _cartItems.any((item) => item.shopid != event.item.shopid)) {
        emit(const CartError("Your cart contains items from a different shop. You can only order from one shop at a time."));
        return;
      }

      // Find if item already exists
      int existingIndex = _cartItems.indexWhere((item) =>
          item.name == event.item.name &&
          item.imageUrl == event.item.imageUrl &&
          item.price == event.item.price &&
          item.category == event.item.category &&
          item.shopid == event.item.shopid);

      if (existingIndex != -1) {
        // Update existing item quantity
        _cartItems[existingIndex] = CartItemModel(
          name: event.item.name,
          price: event.item.price,
          imageUrl: event.item.imageUrl,
          quantity: event.item.quantity,
          category: event.item.category,
          size: event.item.size,
          shopid: event.item.shopid,
          shopname: event.item.shopname,
          shopimage: event.item.shopimage,
        );
      } else {
        // Add new item
        _cartItems.add(event.item);
      }

      emit(_createCartLoadedState());
    } catch (e) {
      emit(CartError("Failed to add item to cart: ${e.toString()}"));
    }
  }

  void _onRemoveItemFromCart(RemoveItemFromCart event, Emitter<CartState> emit) {
    try {
      _cartItems.removeWhere((item) =>
          item.name == event.item.name &&
          item.imageUrl == event.item.imageUrl &&
          item.price == event.item.price &&
          item.category == event.item.category &&
          item.shopid == event.item.shopid);

      emit(_createCartLoadedState());
    } catch (e) {
      emit(CartError("Failed to remove item from cart: ${e.toString()}"));
    }
  }

  void _onUpdateItemQuantity(UpdateItemQuantity event, Emitter<CartState> emit) {
    try {
      int existingIndex = _cartItems.indexWhere((item) =>
          item.name == event.item.name &&
          item.imageUrl == event.item.imageUrl &&
          item.price == event.item.price &&
          item.category == event.item.category &&
          item.shopid == event.item.shopid);

      if (existingIndex != -1) {
        if (event.newQuantity <= 0) {
          _cartItems.removeAt(existingIndex);
        } else {
          _cartItems[existingIndex] = CartItemModel(
            name: event.item.name,
            price: event.item.price,
            imageUrl: event.item.imageUrl,
            quantity: event.newQuantity,
            category: event.item.category,
            size: event.item.size,
            shopid: event.item.shopid,
            shopname: event.item.shopname,
            shopimage: event.item.shopimage,
          );
        }
      }

      emit(_createCartLoadedState());
    } catch (e) {
      emit(CartError("Failed to update item quantity: ${e.toString()}"));
    }
  }

  void _onClearCart(ClearCart event, Emitter<CartState> emit) {
    try {
      _cartItems.clear();
      emit(_createCartLoadedState());
    } catch (e) {
      emit(CartError("Failed to clear cart: ${e.toString()}"));
    }
  }

  CartLoaded _createCartLoadedState() {
    final totalPrice = _cartItems.fold<int>(
      0,
      (sum, item) => sum + (item.price * item.quantity),
    );

    final itemCount = _cartItems.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );

    return CartLoaded(
      items: List.from(_cartItems),
      totalPrice: totalPrice,
      itemCount: itemCount,
    );
  }

  // Getter for cart items (for external access)
  List<CartItemModel> get cartItems => List.from(_cartItems);
}