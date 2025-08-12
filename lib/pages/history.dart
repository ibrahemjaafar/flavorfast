import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flavorfast/Model/order_model.dart';
import 'package:flavorfast/ccolor.dart';
import 'package:flavorfast/pages/deliverditemview.dart';
import 'package:flavorfast/pages/order_tracking.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  final ValueNotifier<List<OrderModel>> _ordersNotifier = ValueNotifier([]);
  final ValueNotifier<bool> _isLoadingNotifier = ValueNotifier(true);
  StreamSubscription<QuerySnapshot>? _firebaseSubscription;

  @override
  void initState() {
    super.initState();
    _listenToOrders();
  }

  void _listenToOrders() {
    _firebaseSubscription = FirebaseFirestore.instance
        .collection('orders')
        .where('userid', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .snapshots()
        .listen((snapshot) async {
      final orders = <OrderModel>[];

      for (final doc in snapshot.docs) {
        final data = doc.data();

        final Map<String, dynamic> timestampsMap =
            Map<String, dynamic>.from(data['timestamps'] ?? {});

        final OrderTimestamps timestamps = OrderTimestamps(
          orderedAt: timestampsMap['orderedAt']?.toString() ?? '',
          preparing: timestampsMap['Preparing']?.toString(),
          pickedAt: timestampsMap['pickedAt']?.toString(),
          deliveredAt: timestampsMap['deliveredAt']?.toString(),
        );

        final List<dynamic> itemsList = List.from(data['items'] ?? []);

        final order = OrderModel(
          userName: data['userName']?.toString() ?? '',
          userPhone: data['userPhone']?.toString() ?? '',
          shopName: data['shopName']?.toString() ?? '',
          shopPhone: data['shopPhone']?.toString() ?? '',
          shopImage: data['shopimage']?.toString() ?? '',
          userLocation: data['userlocation']?.toString() ?? '',
          orderedAt: data['orderdAt']?.toString() ?? '',
          orderId: data['orderid']?.toString() ?? '',
          userId: data['userid']?.toString() ?? '',
          shopId: data['shopid']?.toString() ?? '',
          items: itemsList,
          total: (data['total'] ?? 0).toDouble(),
          note: data['note']?.toString() ?? '',
          deliveryId: data['dliveryid']?.toString(),
          timestamps: timestamps,
          status: data['status']?.toString() ?? 'pending',
          shopStatus: data['shopStatus']?.toString() ?? 'pending',
          deliveryStatus: data['deliveryStatus']?.toString() ?? 'waiting',
        );

        orders.add(order);
      }

      // Update the ValueNotifier - this triggers ValueListenableBuilder
      _ordersNotifier.value = orders.reversed.toList();
      _isLoadingNotifier.value = false;
    }, onError: (error) {
      print('Error listening to orders: $error');
      _isLoadingNotifier.value = false;
    });
  }

  @override
  void dispose() {
    _firebaseSubscription?.cancel();
    _ordersNotifier.dispose();
    _isLoadingNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.01),
              Text(
                'Orders',
                style: TextStyle(
                  color: Ccolor.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Expanded(
                child: ValueListenableBuilder<bool>(
                  valueListenable: _isLoadingNotifier,
                  builder: (context, isLoading, _) {
                    if (isLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: Ccolor.primary,
                        ),
                      );
                    }

                    return ValueListenableBuilder<List<OrderModel>>(
                      valueListenable: _ordersNotifier,
                      builder: (context, orders, _) {
                        if (orders.isEmpty) {
                          return Center(
                            child: Text(
                              'Sorry, you don\'t have any orders',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          );
                        }

                        return SingleChildScrollView(
                          child: Column(
                            children: orders.map<Widget>((order) {
                              return _buildOrderCard(order, size);
                            }).toList(),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderCard(OrderModel item, Size size) {
    late List<String> ordersname;
    ordersname = item.items
        .map<String>((item) => item['name']?.toString() ?? '')
        .toList();

    return Container(
      margin: EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: size.width,
        height: size.height * 0.2,
        child: Stack(
          children: [
            Positioned(
              child: Image.asset(
                item.shopImage,
                width: size.width * 0.2,
                height: size.height * 0.12,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: size.width * 0.2,
                    height: size.height * 0.12,
                    color: Colors.grey[300],
                    child: Icon(Icons.restaurant, color: Colors.grey[600]),
                  );
                },
              ),
            ),
            Positioned(
              top: size.height * 0.02,
              left: size.width * 0.23,
              child: Text(
                item.shopName,
                style: TextStyle(
                    color: Color(0xff333333),
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Positioned(
              top: size.height * 0.05,
              left: size.width * 0.23,
              child: SizedBox(
                width: size.width * 0.7,
                child: Text(
                  item.orderedAt,
                  style: TextStyle(
                      color: Color(0xff666666),
                      fontSize: 14,
                      fontWeight: FontWeight.w400),
                ),
              ),
            ),
            Positioned(
              top: size.height * 0.07,
              left: size.width * 0.23,
              child: Text(
                formatToIQDManual(item.total.toInt()),
                style: TextStyle(
                    color: Color(0xff333333),
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Positioned(
              top: size.height * 0.02,
              left: size.width * 0.7,
              child: Container(
                width: 80,
                height: 25,
                decoration: BoxDecoration(
                    color: item.status == 'pending'
                        ? Ccolor.primary
                        : item.status == 'On Way'
                            ? Color(0xff3B82F6)
                            : item.status == 'Delivered'
                                ? Color(0xff10B981)
                                : Colors.red,
                    borderRadius: BorderRadius.circular(25)),
                alignment: Alignment.center,
                child: Text(
                  item.status,
                  style: TextStyle(color: Ccolor.white, fontSize: 11),
                ),
              ),
            ),
            Positioned(
              top: size.height * 0.11,
              left: size.width * 0.12,
              child: SizedBox(
                width: size.width * 0.75,
                child: Text(
                  '${item.items.length} items • ${ordersname.join(', ')}',
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Positioned(
              top: size.height * 0.14,
              left: size.width * 0.12,
              child: Container(
                alignment: Alignment.center,
                width: 90,
                height: 34,
                decoration: BoxDecoration(
                    color: Ccolor.white,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Ccolor.primary)),
                child: item.status == 'On Way'
                    ? TextButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              CupertinoPageRoute(
                                builder: (context) =>
                                    order_tracking(orderId: item.orderId),
                              ));
                        },
                        child: Text(
                          'Est.25 min',
                          style: TextStyle(color: Ccolor.primary, fontSize: 12),
                        ),
                      )
                    : TextButton(
                        onPressed: () {
                          if (item.status == 'pending') {
                            Navigator.push(
                                context,
                                CupertinoPageRoute(
                                  builder: (context) =>
                                      order_tracking(orderId: item.orderId),
                                ));
                          }
                          if (item.status == 'Delivered') {
                            Navigator.push(
                                context,
                                CupertinoPageRoute(
                                  builder: (context) =>
                                      Deliverditemview(item: item),
                                ));
                          }
                        },
                        child: Text(
                          'View Items',
                          style: TextStyle(color: Ccolor.primary, fontSize: 12),
                        ),
                      ),
              ),
            ),
            Visibility(
              visible: item.status == 'Delivere',
              child: Positioned(
                top: size.height * 0.14,
                left: size.width * 0.35,
                child: Container(
                  alignment: Alignment.center,
                  width: 90,
                  height: 34,
                  decoration: BoxDecoration(
                    color: Ccolor.primary,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Reorder',
                      style: TextStyle(color: Ccolor.white, fontSize: 12),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String formatToIQDManual(int price) {
    String numStr = price.toString();
    String result = '';

    for (int i = 0; i < numStr.length; i++) {
      if (i > 0 && (numStr.length - i) % 3 == 0) {
        result += ',';
      }
      result += numStr[i];
    }

    return '$result IQD';
  }
}
