// lib/bloc/shop/shop_event.dart
import 'package:equatable/equatable.dart';

abstract class ShopEvent extends Equatable {
  const ShopEvent();

  @override
  List<Object?> get props => [];
}

class LoadShops extends ShopEvent {
  const LoadShops();
}

class RefreshShops extends ShopEvent {
  const RefreshShops();
}

class FilterShopsByCategory extends ShopEvent {
  final String category;

  const FilterShopsByCategory(this.category);

  @override
  List<Object?> get props => [category];
}

class SearchShops extends ShopEvent {
  final String query;

  const SearchShops(this.query);

  @override
  List<Object?> get props => [query];
}

class ClearShopFilter extends ShopEvent {
  const ClearShopFilter();
}