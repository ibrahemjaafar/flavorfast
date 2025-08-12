// lib/bloc/shop/shop_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../Model/shop_model.dart';
import 'shop_event.dart';
import 'shop_state.dart';

class ShopBloc extends Bloc<ShopEvent, ShopState> {
  final Box<ShopModel> _shopBox;

  ShopBloc()
      : _shopBox = Hive.box<ShopModel>('shop'),
        super(const ShopInitial()) {
    on<LoadShops>(_onLoadShops);
    on<RefreshShops>(_onRefreshShops);
    on<FilterShopsByCategory>(_onFilterShopsByCategory);
    on<SearchShops>(_onSearchShops);
    on<ClearShopFilter>(_onClearShopFilter);

    // Listen to Hive box changes
    _shopBox.listenable().addListener(() {
      add(const RefreshShops());
    });
  }

  void _onLoadShops(LoadShops event, Emitter<ShopState> emit) {
    try {
      emit(const ShopLoading());
      final shops = _shopBox.values.toList();
      emit(ShopLoaded(
        shops: shops,
        filteredShops: shops,
      ));
    } catch (e) {
      emit(ShopError("Failed to load shops: ${e.toString()}"));
    }
  }

  void _onRefreshShops(RefreshShops event, Emitter<ShopState> emit) {
    try {
      final shops = _shopBox.values.toList();

      if (state is ShopLoaded) {
        final currentState = state as ShopLoaded;
        List<ShopModel> filteredShops = shops;

        // Apply current filter if exists
        if (currentState.currentFilter != null) {
          filteredShops =
              _filterShopsByCategory(shops, currentState.currentFilter!);
        }

        // Apply current search if exists
        if (currentState.searchQuery != null &&
            currentState.searchQuery!.isNotEmpty) {
          filteredShops =
              _searchShops(filteredShops, currentState.searchQuery!);
        }

        emit(currentState.copyWith(
          shops: shops,
          filteredShops: filteredShops,
        ));
      } else {
        emit(ShopLoaded(
          shops: shops,
          filteredShops: shops,
        ));
      }
    } catch (e) {
      emit(ShopError("Failed to refresh shops: ${e.toString()}"));
    }
  }

  void _onFilterShopsByCategory(
      FilterShopsByCategory event, Emitter<ShopState> emit) {
    try {
      if (state is ShopLoaded) {
        final currentState = state as ShopLoaded;
        final filteredShops =
            _filterShopsByCategory(currentState.shops, event.category);

        emit(currentState.copyWith(
          filteredShops: filteredShops,
          currentFilter: event.category,
        ));
      }
    } catch (e) {
      emit(ShopError("Failed to filter shops: ${e.toString()}"));
    }
  }

  void _onSearchShops(SearchShops event, Emitter<ShopState> emit) {
    try {
      if (state is ShopLoaded) {
        final currentState = state as ShopLoaded;
        List<ShopModel> shopsToSearch = currentState.shops;

        // Apply current filter first if exists
        if (currentState.currentFilter != null) {
          shopsToSearch = _filterShopsByCategory(
              shopsToSearch, currentState.currentFilter!);
        }

        final filteredShops = _searchShops(shopsToSearch, event.query);

        emit(currentState.copyWith(
          filteredShops: filteredShops,
          searchQuery: event.query,
        ));
      }
    } catch (e) {
      emit(ShopError("Failed to search shops: ${e.toString()}"));
    }
  }

  void _onClearShopFilter(ClearShopFilter event, Emitter<ShopState> emit) {
    try {
      if (state is ShopLoaded) {
        final currentState = state as ShopLoaded;
        emit(currentState.copyWith(
          filteredShops: currentState.shops,
          currentFilter: null,
          searchQuery: null,
        ));
      }
    } catch (e) {
      emit(ShopError("Failed to clear filter: ${e.toString()}"));
    }
  }

  List<ShopModel> _filterShopsByCategory(
      List<ShopModel> shops, String category) {
    return shops
        .where((shop) => shop.categories
            .any((cat) => cat.toLowerCase().contains(category.toLowerCase())))
        .toList();
  }

  List<ShopModel> _searchShops(List<ShopModel> shops, String query) {
    if (query.isEmpty) return shops;

    return shops
        .where((shop) =>
            shop.shopName.toLowerCase().contains(query.toLowerCase()) ||
            shop.categories.any((category) =>
                category.toLowerCase().contains(query.toLowerCase())))
        .toList();
  }

  @override
  Future<void> close() {
    _shopBox.listenable().removeListener(() {});
    return super.close();
  }
}
