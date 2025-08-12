import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flavorfast/bloc/map/map_event.dart';
import 'package:flavorfast/bloc/map/map_state.dart';
import 'package:latlong2/latlong.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  StreamSubscription? _deliveryLocationSubscription;

  MapBloc() : super(MapInitial()) {
    on<LoadMapData>(_onLoadMapData);
    on<UpdateDeliveryLocation1>(
      (event, emit) {
        if (state is MapLoaded) {
          final currentState = state as MapLoaded;
          emit(MapLoaded(
            userLocation: currentState.userLocation,
            deliveryLocation: event.newLocation,
            shopLocation: currentState.shopLocation,
            deliveryStatus: currentState.deliveryStatus,
          ));
        }
      },
    );
  }

  // In your map_bloc.dart file, update the _onLoadMapData method:

  Future<void> _onLoadMapData(LoadMapData event, Emitter<MapState> emit) async {
    emit(MapLoading());

    try {
      // Get order document
      final orderDoc =
          await _firestore.collection('orders').doc(event.orderId).get();

      if (!orderDoc.exists) {
        emit(MapError('Order not found'));
        return;
      }

      final orderData = orderDoc.data()!;

      // Handle GeoPoint for user location
      final GeoPoint userGeoPoint = orderData['userlocation'] as GeoPoint;
      final userLocation = LatLng(
        userGeoPoint.latitude,
        userGeoPoint.longitude,
      );

      // Handle GeoPoint for shop location
      final GeoPoint shopGeoPoint = orderData['shoplocation'] as GeoPoint;
      final shopLocation = LatLng(
        shopGeoPoint.latitude,
        shopGeoPoint.longitude,
      );

      // For delivery app, we need to track real-time location
      if (event.isDeliveryApp) {
        // Start listening to delivery person's location updates
        _deliveryLocationSubscription?.cancel();
        _deliveryLocationSubscription = _firestore
            .collection('users')
            .doc(orderData['deliveryid'])
            .snapshots()
            .listen((snapshot) {
          if (snapshot.exists) {
            final deliveryData = snapshot.data()!;
            final GeoPoint deliveryGeoPoint =
                deliveryData['locaton'] as GeoPoint;
            final deliveryLocation = LatLng(
              deliveryGeoPoint.latitude,
              deliveryGeoPoint.longitude,
            );
            add(UpdateDeliveryLocation1(
                deliveryLocation, orderData['deliveryid']));
          }
        });
      } else {
        // For customer app, get initial delivery location
        final deliveryDoc = await _firestore
            .collection('users')
            .doc(orderData['deliveryid'])
            .get();
        final deliveryLocation = deliveryDoc.exists
            ? LatLng(
                (deliveryDoc.data()!['locaton'] as GeoPoint).latitude,
                (deliveryDoc.data()!['locaton'] as GeoPoint).longitude,
              )
            : null;

        emit(MapLoaded(
          userLocation: userLocation,
          deliveryLocation: deliveryLocation,
          shopLocation: shopLocation,
          deliveryStatus: orderData['deliveryStatus'],
        ));
      }
    } catch (e) {
      emit(MapError('Failed to load map data: $e'));
    }
  }

  void _onUpdateDeliveryLocation1(
      UpdateDeliveryLocation1 event, Emitter<MapState> emit) {
    if (state is MapLoaded) {
      final currentState = state as MapLoaded;
      emit(MapLoaded(
        userLocation: currentState.userLocation,
        deliveryLocation: event.newLocation,
        shopLocation: currentState.shopLocation,
        deliveryStatus: currentState.deliveryStatus,
      ));
    }
  }

  @override
  Future<void> close() {
    _deliveryLocationSubscription?.cancel();
    return super.close();
  }
}
