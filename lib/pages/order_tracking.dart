import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flavorfast/ccolor.dart';
import 'package:flavorfast/pages/map.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

// ignore: must_be_immutable, camel_case_types
class order_tracking extends StatefulWidget {
  late String orderId;

  order_tracking({super.key, required this.orderId});

  @override
  State<order_tracking> createState() => _order_trackingState();
}

class _order_trackingState extends State<order_tracking> {
  FirebaseFirestore instance = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Order tracking',
              style:
                  const TextStyle(fontSize: 17, fontWeight: FontWeight.w400)),
        ),
        body: Padding(
            padding: const EdgeInsets.all(10),
            child: StreamBuilder(
                stream: getData(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  } else {
                    var data = snapshot.data!.docs.first;
                    List<dynamic> len = data.get('items');
                    Map a = data.get('timestamps');
                    if (snapshot.data!.docs.isEmpty) {
                      return Center(
                        child: Text('empty'),
                      );
                    } else {
                      return Column(
                        children: [
                          Container(
                            padding: EdgeInsets.only(top: 10, left: 20),
                            alignment: Alignment.topLeft,
                            width: size.width,
                            height: size.height * 0.15,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(size.width * 0.04),
                              border: Border.all(
                                  width: 2, color: Color(0xffE0E0E0)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Order #${data.get('orderid')} ',
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold)),
                                Text(
                                    '${len.length} items • ${formatToIQDManual(data.get('total'))} ',
                                    style: const TextStyle(
                                        color: Color(0xff666666),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400)),
                                Text('Estimated Delivery',
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold)),
                                Text('20-25 minutes',
                                    style: TextStyle(
                                        color: Ccolor.primary,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400)),
                                Text(data.get('orderdAt'),
                                    style: const TextStyle(
                                        color: Color(0xff666666),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400)),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: size.height * 0.01,
                          ),
                          StreamBuilder<DocumentSnapshot>(
                            stream: instance
                                .collection('users')
                                .doc('${data.get('dliveryid')}')
                                .snapshots(),
                            builder: (context, deliverySnapshot) {
                              if (deliverySnapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return Container(
                                  padding: EdgeInsets.only(top: 10, left: 20),
                                  alignment: Alignment.topLeft,
                                  width: size.width,
                                  height: size.height * 0.15,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        size.width * 0.04),
                                    border: Border.all(
                                        width: 2, color: Color(0xffE0E0E0)),
                                  ),
                                  child: Center(
                                      child: CircularProgressIndicator()),
                                );
                              }

                              if (deliverySnapshot.hasError ||
                                  !deliverySnapshot.hasData ||
                                  !deliverySnapshot.data!.exists) {
                                return Container(
                                  padding: EdgeInsets.only(top: 10, left: 20),
                                  alignment: Alignment.topLeft,
                                  width: size.width,
                                  height: size.height * 0.15,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        size.width * 0.04),
                                    border: Border.all(
                                        width: 2, color: Color(0xffE0E0E0)),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Text(
                                        'Delivery info not available please wait to delivery staff',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Color(0xff666666),
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }

                              Map<String, dynamic> deliveryInfo =
                                  deliverySnapshot.data!.data()
                                      as Map<String, dynamic>;

                              return Container(
                                padding: EdgeInsets.only(top: 10, left: 20),
                                alignment: Alignment.topLeft,
                                width: size.width,
                                height: size.height * 0.12,
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(size.width * 0.04),
                                  border: Border.all(
                                      width: 2, color: Color(0xffE0E0E0)),
                                ),
                                child: Row(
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('Delivery Driver',
                                            style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold)),
                                        Text('${deliveryInfo['name'] ?? 'N/A'}',
                                            style: TextStyle(
                                                color: Color(0xff666666),
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400)),
                                        Text(
                                            'Phone: ${deliveryInfo['phone'] ?? 'N/A'}',
                                            style: TextStyle(
                                                color: Color(0xff666666),
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400)),
                                        Text(
                                            'License: ${deliveryInfo['license'] ?? 'N/A'}',
                                            style: TextStyle(
                                                color: Ccolor.primary,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400)),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          SizedBox(
                            height: size.height * 0.01,
                          ),
                          Container(
                            padding: EdgeInsets.only(top: 10, left: 20),
                            alignment: Alignment.topLeft,
                            width: size.width,
                            height: size.height * 0.4,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(size.width * 0.04),
                              border: Border.all(
                                  width: 2, color: Color(0xffE0E0E0)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Order Progress',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 20),
                                // Dynamic Order Status Items
                                _buildOrderStatusItem(
                                  icon: Icons.assignment,
                                  title: 'Order Placed',
                                  subtitle: 'Your order has been confirmed',
                                  time: _formatTime(a['orderedAt']),
                                  statusColor: _getStepColor(
                                      'orderedAt', data.get('status'), a),
                                  isCompleted: _isStepCompleted(
                                      'orderedAt', data.get('status'), a),
                                  currentStatus: data.get('status'),
                                  stepStatus: 'order_placed',
                                ),
                                if (_shouldShowConnector('orderedAt', a))
                                  _buildConnectorLine(),

                                _buildOrderStatusItem(
                                  icon: Icons.restaurant,
                                  title: 'Preparing',
                                  subtitle: 'Your food is being prepared',
                                  time: _formatTime(a['Preparing']),
                                  status: _getStepStatusText(
                                      'Preparing', data.get('status'), a),
                                  statusColor: _getStepColor(
                                      'Preparing', data.get('status'), a),
                                  isCompleted: _isStepCompleted(
                                      'Preparing', data.get('status'), a),
                                  currentStatus: data.get('status'),
                                  stepStatus: 'preparing',
                                ),
                                if (_shouldShowConnector('Preparing', a))
                                  _buildConnectorLine(),

                                _buildOrderStatusItem(
                                  icon: Icons.delivery_dining,
                                  title: 'On Way',
                                  subtitle: 'Driver is on the way',
                                  time: _formatTime(a['pickedAt']),
                                  status: _getStepStatusText(
                                      'pickedAt', data.get('status'), a),
                                  statusColor: _getStepColor(
                                      'pickedAt', data.get('status'), a),
                                  isCompleted: _isStepCompleted(
                                      'pickedAt', data.get('status'), a),
                                  currentStatus: data.get('status'),
                                  stepStatus: 'on_way',
                                ),
                                // if (_shouldShowConnector('pickedAt', a))
                                _buildConnectorLine(),

                                _buildOrderStatusItem(
                                  icon: Icons.check_circle,
                                  title: 'Delivered',
                                  subtitle: 'Order has been delivered',
                                  time: _formatTime(a['deliveredAt']),
                                  status: _getStepStatusText(
                                      'deliveredAt', data.get('status'), a),
                                  statusColor: _getStepColor(
                                      'deliveredAt', data.get('status'), a),
                                  isCompleted: _isStepCompleted(
                                      'deliveredAt', data.get('status'), a),
                                  currentStatus: data.get('status'),
                                  stepStatus: 'delivered',
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: size.height * 0.01,
                          ),
                          Visibility(
                            visible: a['pickedAt'] != null,
                            child: InkWell(
                              onTap: () async {
                                await checkPermissionAndNavigate(context, data);

                                //                 final GeoPoint shopgeo =
                                //                     data.get('shoplocation');
                                //                 final GeoPoint geo = data.get('userlocation');

                                //                 final gmaps.LatLng shopLocation = gmaps.LatLng(
                                //                     shopgeo.latitude, shopgeo.longitude);
                                //                 final gmaps.LatLng userLocation =
                                //                     gmaps.LatLng(geo.latitude, geo.longitude);

                                //                 Navigator.push(
                                //                   context,
                                //                   CupertinoPageRoute(
                                //                       builder: (context) => BlocProvider(
                                //   create: (_) => LocationBloc()..add(StartLocationTracking()),
                                //   child: const LiveTrackingMap(),
                                // ),),
                                //                 );
//    OrderTrackingMap(
                                //     // orderId: data['orderid'],
                                //     // destination: LatLng(37.7749, -122.4194),
                                //   ),
                                // ));
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: Ccolor.primary,
                                ),
                                height: 56,
                                width: size.width,
                                child: Center(
                                  child: Text(
                                    'View Maps',
                                    style: TextStyle(
                                      color: Ccolor.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                  }
                })));
  }

  Stream<QuerySnapshot> getData() {
    return instance
        .collection('orders')
        .where('orderid', isEqualTo: widget.orderId)
        .snapshots();
  }

  static String formatToIQDManual(int amount) {
    final numStr = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < numStr.length; i++) {
      if (i > 0 && (numStr.length - i) % 3 == 0) buffer.write(',');
      buffer.write(numStr[i]);
    }
    return '${buffer.toString()} IQD';
  }

  Widget _buildConnectorLine() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(
            left: 20.0), // Adjust to align with the center of the icon
        child: Container(
          width: 2.0,
          height: 30.0, // Adjust height between items
          color: Colors.grey[300],
        ),
      ),
    );
  }

  String _formatTime(dynamic timestamp) {
    if (timestamp == null) return '';

    // If timestamp is a Firestore Timestamp
    if (timestamp is Timestamp) {
      DateTime dateTime = timestamp.toDate();
      return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    }

    // If timestamp is already a string (like "1:55")
    if (timestamp is String) {
      return timestamp;
    }

    return '';
  }

  Color _getStepColor(String step, String currentStatus, Map timestamps) {
    if (timestamps[step] != null) {
      return Colors.green; // Completed
    } else if (_isCurrentStep(step, currentStatus, timestamps)) {
      return Colors.orange; // In progress
    } else {
      return Colors.grey; // Pending
    }
  }

  String _getStepStatusText(String step, String currentStatus, Map timestamps) {
    if (timestamps[step] != null) {
      return _formatTime(timestamps[step]);
    } else if (_isCurrentStep(step, currentStatus, timestamps)) {
      return 'In Progress';
    } else {
      return 'Pending';
    }
  }

  bool _isCurrentStep(
      String timestampKey, String currentStatus, Map timestamps) {
    // Get the current step that should be "In Progress"
    String currentInProgressStep = _getCurrentInProgressStep(timestamps);

    // Map timestamp keys to step names
    Map<String, String> stepMapping = {
      'orderedAt': 'order_placed',
      'Preparing': 'preparing',
      'pickedAt': 'on_way',
      'deliveredAt': 'delivered',
    };

    return stepMapping[timestampKey] == currentInProgressStep;
  }

  String _getCurrentInProgressStep(Map timestamps) {
    // Find the next step that should be "In Progress"
    List<String> steps = ['orderedAt', 'Preparing', 'pickedAt', 'deliveredAt'];
    List<String> stepNames = [
      'order_placed',
      'preparing',
      'on_way',
      'delivered'
    ];

    for (int i = 0; i < steps.length; i++) {
      // If this step is not completed (null), it should be "In Progress"
      if (timestamps[steps[i]] == null) {
        return stepNames[i];
      }
    }

    // If all steps are completed, return the last step
    return 'delivered';
  }

  bool _isStepCompleted(String step, String currentStatus, Map timestamps) {
    // Step is completed if it has a timestamp and it's not null
    return timestamps[step] != null;
  }

  bool _shouldShowConnector(String step, Map timestamps) {
    // Show connector if this step is completed or if it's the next step to be completed
    String currentInProgressStep = _getCurrentInProgressStep(timestamps);

    List<String> steps = ['orderedAt', 'Preparing', 'pickedAt', 'deliveredAt'];
    List<String> stepNames = [
      'order_placed',
      'preparing',
      'on_way',
      'delivered'
    ];

    int currentInProgressIndex = stepNames.indexOf(currentInProgressStep);
    int stepIndex = steps.indexOf(step);

    // Show connector if step is completed or if it's before or at the current in-progress step
    return timestamps[step] != null || stepIndex <= currentInProgressIndex;
  }

// Update the _buildOrderStatusItem method to handle the new parameters:
  Widget _buildOrderStatusItem({
    required IconData icon,
    required String title,
    required String subtitle,
    String? time,
    String? status,
    required Color statusColor,
    required bool isCompleted,
    required String currentStatus,
    required String stepStatus,
  }) {
    // Don't show steps that haven't been reached yet and don't have timestamps
    if (time == '' && status == 'Pending' && !isCompleted) {
      List<String> steps = ['order_placed', 'preparing', 'on_way', 'delivered'];
      steps.indexOf(currentStatus);
      steps.indexOf(stepStatus);

      // Only show if it's the next immediate step or current step
      if (currentStatus == stepStatus ||
          _isCurrentStep(stepStatus, currentStatus, {})) {
        return SizedBox.shrink();
      }
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? Colors.green
                    : currentStatus == stepStatus
                        ? Colors.orange.shade100
                        : Colors.grey[300],
                border: Border.all(
                  color: statusColor,
                  width: 2,
                ),
              ),
              padding: EdgeInsets.all(8),
              child: Icon(
                icon,
                color: isCompleted ? Colors.white : statusColor,
                size: 20,
              ),
            ),
          ],
        ),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isCompleted || currentStatus == stepStatus
                      ? Colors.black
                      : Colors.black54,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        if (time != null && time.isNotEmpty)
          Text(
            time,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: statusColor,
            ),
          ),
        if (status != null && (time == null || time.isEmpty))
          Text(
            status,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: statusColor,
            ),
          ),
        SizedBox(
          width: 15,
        )
      ],
    );
  }

  Future<void> checkPermissionAndNavigate(
      BuildContext context, QueryDocumentSnapshot<Object?> data) async {
    var status = await Permission.location.status;
    String deliveeryid = data.get('dliveryid');
    GeoPoint userlocation = data.get('userlocation');
    if (status.isGranted) {
      Navigator.push(
        context,
        CupertinoPageRoute(
            builder: (context) => LiveTrackingMap(
                  orderId: widget.orderId,
                  deliveryId: deliveeryid,
                  userLocation: userlocation,
                )
            // BlocProvider(
            //   create: (context) => DeliveryMapBloc(),
            //   child: DeliveryMapPage(
            //     deliveryId: 'F53azU2Xb2YCBa7BDnKG',
            //     orderId: widget.orderId,
            //   ),
            // ),
            ),
      );
      // BlocProvider(
      //   create: (_) => LocationBloc()..add(StartLocationTracking()),
      //   child: const LiveTrackingMap(),
      // ),
    } else if (status.isDenied) {
      // Request permission
      var result = await Permission.location.request();

      if (result.isGranted) {
        Navigator.push(
          context,
          CupertinoPageRoute(
              builder: (context) => LiveTrackingMap(
                    orderId: widget.orderId,
                    deliveryId: deliveeryid,
                    userLocation: userlocation,
                  )
              // BlocProvider(
              //   create: (context) => DeliveryMapBloc(),
              //   child: DeliveryMapPage(
              //     deliveryId: 'F53azU2Xb2YCBa7BDnKG',
              //     orderId: widget.orderId,
              //   ),
              // ),
              ),
        );
      } else {
        // Permission denied, show a message or handle accordingly
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Location permission is required to proceed.')),
        );
      }
    } else if (status.isPermanentlyDenied) {
      // Open app settings so the user can enable permission manually
      await openAppSettings();
    }
  }
}
