
import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

abstract class MapState extends Equatable {
  const MapState();

  @override
  List<Object> get props => [];
}

class MapInitial extends MapState {}

class MapLoading extends MapState {}

class MapLoaded extends MapState {
  final LatLng userLocation;
  final LatLng? deliveryLocation;
  final LatLng shopLocation;
  final String deliveryStatus;

  const MapLoaded({
    required this.userLocation,
    this.deliveryLocation,
    required this.shopLocation,
    required this.deliveryStatus,
  });

  @override
  List<Object> get props => [userLocation, deliveryLocation ?? LatLng(0,0), shopLocation, deliveryStatus];
}

class MapError extends MapState {
  final String message;

  const MapError(this.message);

  @override
  List<Object> get props => [message];
}