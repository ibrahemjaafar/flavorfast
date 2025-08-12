
import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

abstract class MapEvent extends Equatable {
  const MapEvent();

  @override
  List<Object> get props => [];
}

class LoadMapData extends MapEvent {
  final String orderId;
  final bool isDeliveryApp;

  const LoadMapData(this.orderId, this.isDeliveryApp);
}

class UpdateDeliveryLocation1 extends MapEvent {
  final LatLng newLocation;
  final String deliveryId;

  const UpdateDeliveryLocation1(this.newLocation, this.deliveryId);
}