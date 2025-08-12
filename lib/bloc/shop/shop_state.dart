// lib/bloc/shop/shop_state.dart
import 'package:equatable/equatable.dart';
import '../../Model/shop_model.dart';

abstract class ShopState extends Equatable {
  const ShopState();

  @override
  List<Object?> get props => [];
}

class ShopInitial extends ShopState {
  const ShopInitial();
}

class ShopLoading extends ShopState {
  const ShopLoading();
}

class ShopLoaded extends ShopState {
  final List<ShopModel> shops;
  final List<ShopModel> filteredShops;
  final String? currentFilter;
  final String? searchQuery;

  const ShopLoaded({
    required this.shops,
    required this.filteredShops,
    this.currentFilter,
    this.searchQuery,
  });

  @override
  List<Object?> get props => [shops, filteredShops, currentFilter, searchQuery];

  ShopLoaded copyWith({
    List<ShopModel>? shops,
    List<ShopModel>? filteredShops,
    String? currentFilter,
    String? searchQuery,
  }) {
    return ShopLoaded(
      shops: shops ?? this.shops,
      filteredShops: filteredShops ?? this.filteredShops,
      currentFilter: currentFilter ?? this.currentFilter,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class ShopError extends ShopState {
  final String message;

  const ShopError(this.message);

  @override
  List<Object?> get props => [message];
}