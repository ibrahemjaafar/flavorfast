import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flavorfast/ccolor.dart';
import 'package:latlong2/latlong.dart';

import 'package:equatable/equatable.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;

abstract class LiveTrackingEvent extends Equatable {
  const LiveTrackingEvent();

  @override
  List<Object> get props => [];
}

class LoadOrderTracking extends LiveTrackingEvent {
  final String orderId;
  final String deliveryId;

  const LoadOrderTracking({
    required this.orderId,
    required this.deliveryId,
  });

  @override
  List<Object> get props => [orderId, deliveryId];
}

class LocationUpdated extends LiveTrackingEvent {
  final double latitude;
  final double longitude;

  const LocationUpdated({
    required this.latitude,
    required this.longitude,
  });

  @override
  List<Object> get props => [latitude, longitude];
}

class SetUserLocation extends LiveTrackingEvent {
  final double latitude;
  final double longitude;

  const SetUserLocation({
    required this.latitude,
    required this.longitude,
  });

  @override
  List<Object> get props => [latitude, longitude];
}

abstract class LiveTrackingState extends Equatable {
  const LiveTrackingState();

  @override
  List<Object?> get props => [];
}

class LiveTrackingInitial extends LiveTrackingState {}

class LiveTrackingLoading extends LiveTrackingState {}

class LiveTrackingLoaded extends LiveTrackingState {
  final GeoPoint deliveryLocation;
  final GeoPoint userLocation;
  final List<LatLng> routePoints;

  const LiveTrackingLoaded({
    required this.deliveryLocation,
    required this.userLocation,
    this.routePoints = const [],
  });

  @override
  List<Object> get props => [deliveryLocation, userLocation, routePoints];
}

class LiveTrackingError extends LiveTrackingState {
  final String message;

  const LiveTrackingError(this.message);

  @override
  List<Object> get props => [message];
}

class RouteService {
  static const String _baseUrl =
      'https://router.project-osrm.org/route/v1/driving';

  static Future<List<LatLng>> getRoute(LatLng start, LatLng end) async {
    try {
      final url =
          '$_baseUrl/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=full&geometries=geojson';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final coordinates =
            data['routes'][0]['geometry']['coordinates'] as List;

        return coordinates
            .map<LatLng>(
                (coord) => LatLng(coord[1].toDouble(), coord[0].toDouble()))
            .toList();
      }
    } catch (e) {
      print('❌ Error fetching route: $e');
    }

    // Return direct line if API fails
    return [start, end];
  }
}

class LiveTrackingBloc extends Bloc<LiveTrackingEvent, LiveTrackingState> {
  final FirebaseFirestore _firestore;
  StreamSubscription<QuerySnapshot>? _orderSubscription;
  GeoPoint? _userLocation;

  LiveTrackingBloc({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        super(LiveTrackingInitial()) {
    on<LoadOrderTracking>(_onLoadOrderTracking);
    on<LocationUpdated>(_onLocationUpdated);
    on<SetUserLocation>(_onSetUserLocation);
  }

  void _onSetUserLocation(
      SetUserLocation event, Emitter<LiveTrackingState> emit) {
    _userLocation = GeoPoint(event.latitude, event.longitude);
  }

  void _onLoadOrderTracking(
      LoadOrderTracking event, Emitter<LiveTrackingState> emit) async {
    emit(LiveTrackingLoading());

    try {
      await _orderSubscription?.cancel();

      final query = _firestore
          .collection('users')
          .where('deliveryid', isEqualTo: event.deliveryId);

      _orderSubscription = query.snapshots().listen(
        (snapshot) {
          if (snapshot.docs.isEmpty) {
            if (!emit.isDone) {
              emit(const LiveTrackingError('No delivery found'));
            }
            return;
          }

          try {
            final userData = snapshot.docs.first.data();
            GeoPoint? deliveryLocation;

            // Check different field names
            if (userData.containsKey('locaton')) {
              deliveryLocation = userData['locaton'] as GeoPoint?;
            } else if (userData.containsKey('location')) {
              deliveryLocation = userData['location'] as GeoPoint?;
            }

            if (deliveryLocation != null && _userLocation != null) {
              // Add event to update location and fetch route
              add(LocationUpdated(
                latitude: deliveryLocation.latitude,
                longitude: deliveryLocation.longitude,
              ));
            } else {
              if (!emit.isDone) {
                emit(const LiveTrackingError('Location data not available'));
              }
            }
          } catch (e) {
            if (!emit.isDone) {
              emit(LiveTrackingError('Error: $e'));
            }
          }
        },
        onError: (error) {
          if (!emit.isDone && !isClosed) {
            emit(LiveTrackingError('Stream error: $error'));
          }
        },
      );
    } catch (e) {
      if (!emit.isDone) {
        emit(LiveTrackingError('Failed to load tracking: $e'));
      }
    }
  }

  void _onLocationUpdated(
      LocationUpdated event, Emitter<LiveTrackingState> emit) async {
    if (_userLocation == null) return;

    final deliveryLocation = GeoPoint(event.latitude, event.longitude);

    
    final routePoints = await RouteService.getRoute(
      LatLng(deliveryLocation.latitude, deliveryLocation.longitude),
      LatLng(_userLocation!.latitude, _userLocation!.longitude),
    );

    emit(LiveTrackingLoaded(
      deliveryLocation: deliveryLocation,
      userLocation: _userLocation!,
      routePoints: routePoints,
    ));
  }

  @override
  Future<void> close() {
    _orderSubscription?.cancel();
    return super.close();
  }
}

//***************************************************** */
class LiveTrackingMap extends StatelessWidget {
  final String orderId;
  final String deliveryId;
  final GeoPoint userLocation;

  const LiveTrackingMap({
    super.key,
    required this.orderId,
    required this.deliveryId,
    required this.userLocation,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LiveTrackingBloc()
        ..add(SetUserLocation(
          latitude: userLocation.latitude,
          longitude: userLocation.longitude,
        ))
        ..add(LoadOrderTracking(
          orderId: orderId,
          deliveryId: deliveryId,
        )),
      child: LiveTrackingMapView(
        orderId: orderId,
        deliveryId: deliveryId,
        userLocation: userLocation,
      ),
    );
  }
}

class LiveTrackingMapView extends StatelessWidget {
  final String orderId;
  final String deliveryId;
  final GeoPoint userLocation;
  final MapController _mapController = MapController();

  LiveTrackingMapView({
    super.key,
    required this.orderId,
    required this.deliveryId,
    required this.userLocation,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Live Tracking'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _retryLoading(context),
          ),
        ],
      ),
      body: BlocBuilder<LiveTrackingBloc, LiveTrackingState>(
        builder: (context, state) {
          if (state is LiveTrackingError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 60),
                  const SizedBox(height: 16),
                  Text(state.message, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => _retryLoading(context),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is LiveTrackingLoading || state is LiveTrackingInitial) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Loading map data...'),
                ],
              ),
            );
          }

          if (state is LiveTrackingLoaded) {
            print(orderId);
            return _buildMap(
              state,
            );
          }

          return const Center(child: Text('No data available'));
        },
      ),
      floatingActionButton: BlocBuilder<LiveTrackingBloc, LiveTrackingState>(
        builder: (context, state) {
          if (state is LiveTrackingLoaded) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FloatingActionButton(
                  heroTag: "fit_bounds",
                  onPressed: () => _fitBounds(state),
                  tooltip: 'Fit route',
                  child: const Icon(Icons.center_focus_strong),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: "center_user",
                  onPressed: () => _centerOnUser(),
                  tooltip: 'My location',
                  child: const Icon(Icons.my_location),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: "center_delivery",
                  backgroundColor: Colors.red,
                  onPressed: () => _centerOnDelivery(state),
                  tooltip: 'Delivery location',
                  child: const Icon(Icons.delivery_dining),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildMap(LiveTrackingLoaded state) {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        center: LatLng(userLocation.latitude, userLocation.longitude),
        zoom: 15.0,
      ),
      children: [
        TileLayer(
          urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
          subdomains: const ['a', 'b', 'c'],
        ),
        // Route polyline
        if (state.routePoints.isNotEmpty)
          PolylineLayer(
            polylines: [
              Polyline(
                points: state.routePoints,
                strokeWidth: 4.0,
                color: Colors.blue.shade600,
              ),
            ],
          ),
        // Markers
        MarkerLayer(
          markers: [
            Marker(
              point: LatLng(userLocation.latitude, userLocation.longitude),
              width: 30,
              height: 30,
              builder: (context) => Container(
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_pin_circle,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
            // Delivery person marker
            Marker(
              point: LatLng(
                state.deliveryLocation.latitude,
                state.deliveryLocation.longitude,
              ),
              width: 30,
              height: 30,
              builder: (context) => InkWell(
                onTap: () {
                  showOrderDetail(
                    context,
                  );
                },
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.motorcycle,
                    color: Colors.white,
                    size: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _retryLoading(BuildContext context) {
    context.read<LiveTrackingBloc>().add(
          LoadOrderTracking(orderId: orderId, deliveryId: deliveryId),
        );
  }

  void _centerOnUser() {
    _mapController.move(
      LatLng(userLocation.latitude, userLocation.longitude),
      16.0,
    );
  }

  void _centerOnDelivery(LiveTrackingLoaded state) {
    _mapController.move(
      LatLng(
        state.deliveryLocation.latitude,
        state.deliveryLocation.longitude,
      ),
      16.0,
    );
  }

  void _fitBounds(LiveTrackingLoaded state) {
    final userLatLng = LatLng(userLocation.latitude, userLocation.longitude);
    final deliveryLatLng = LatLng(
      state.deliveryLocation.latitude,
      state.deliveryLocation.longitude,
    );

    final bounds = LatLngBounds.fromPoints([userLatLng, deliveryLatLng]);

    _mapController.fitBounds(bounds,
        options: const FitBoundsOptions(
          padding: EdgeInsets.all(50.0),
        ));
  }

  Future<void> showOrderDetail(BuildContext context) {
    return showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      context: context,
      builder: (context) => FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
        future: getData(), // Changed stream to future
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text('No order found'));
          }

          final deliveryInfo = snapshot.data!.docs.first.data();
          return Container(
            padding: EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Color(0xffF7F8FB),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Icon(Icons.person_outline),
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Delivery Driver',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        Text('${deliveryInfo['name'] ?? 'N/A'}',
                            style: TextStyle(
                                color: Color(0xff666666),
                                fontSize: 14,
                                fontWeight: FontWeight.w400)),
                        Text('Phone: ${deliveryInfo['phone'] ?? 'N/A'}',
                            style: TextStyle(
                                color: Color(0xff666666),
                                fontSize: 14,
                                fontWeight: FontWeight.w400)),
                        Text('License: ${deliveryInfo['license'] ?? 'N/A'}',
                            style: TextStyle(
                                color: Ccolor.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w400)),
                      ],
                    ),
                    Expanded(child: SizedBox()),
                    IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.phone,
                          color: Color(0xff4285F4),
                          size: 30,
                        ))
                  ],
                ),
                SizedBox(
                  height: 40,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 300,
                      height: 1,
                      decoration: BoxDecoration(
                          border: Border.all(color: Color(0xffEBEBEB))),
                    ),
                  ],
                ),
                SizedBox(
                  height: 40,
                ),
                Text('Order # ${orderId}',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text('Out for Delivery',
                    style: TextStyle(
                        color: Ccolor.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.w400)),
                Text('Driver picked up your order and is on the way',
                    style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.w400)),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<QuerySnapshot<Map<String, dynamic>>> getData() {
    // Changed return type to Future
    return FirebaseFirestore.instance
        .collection('users')
        .where('deliveryid', isEqualTo: deliveryId)
        .get(); // Changed snapshots() to get()
  }
}
