import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flavorfast/Model/card_item_model.dart';
import 'package:flavorfast/ccolor.dart';
import 'package:flavorfast/data/data.dart';
import 'package:flavorfast/pages/order_tracking.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';

class Cards extends StatefulWidget {
  const Cards({super.key});

  @override
  State<Cards> createState() => _CardsState();
}

class _CardsState extends State<Cards> {
  // late LocationPermission permission;

  TextEditingController noteController = TextEditingController();
  List<CartItemModel> data = Data.data;
  bool _isPlacingOrder = false; // Add this loading state

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: data.isEmpty
            ? const Center(
                child: Text(
                  'Sorry, you don\'t have any orders',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w400),
                ),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Text(
                      'Orders',
                      style: TextStyle(
                        color: Ccolor.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Column(
                      children: List.generate(
                        data.length,
                        (index) => Carditem(data[index], size),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Notes',
                      style: TextStyle(
                        color: Ccolor.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: size.width * 0.8,
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom:
                              BorderSide(color: Color(0xffC1C7D0), width: 1.0),
                        ),
                      ),
                      child: TextField(
                        controller: noteController,
                        decoration: InputDecoration(
                          hintText: 'Write your Notes',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 16,
                          ),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 12),
                                child: Icon(
                                  Icons.assignment_outlined,
                                  color: Color(0xff001833),
                                  size: 22,
                                ),
                              ),
                              SizedBox(width: 4),
                              VerticalDivider(
                                  color: Color(0xffC1C7D0),
                                  width: 1,
                                  thickness: 1),
                            ],
                          ),
                          border: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 16),
                        ),
                        style: const TextStyle(
                            fontSize: 16, color: Colors.black87),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Checkout',
                      style: TextStyle(
                        color: Ccolor.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text('Subtotal (${data.length})', style: _textStyle()),
                        const Spacer(),
                        Text(formatToIQDManual(totalprice()),
                            style: _textStyle()),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text('Delivery', style: _textStyle()),
                        const Spacer(),
                        const Text('3,000 IQD',
                            style: TextStyle(color: Colors.black87)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Text('Total',
                            style: TextStyle(fontWeight: FontWeight.w500)),
                        const Spacer(),
                        Text(formatToIQDManual(totalprice() + 3000),
                            style: _textStyle()),
                      ],
                    ),
                    SizedBox(height: 10),
                    // Updated button with loading state
                    InkWell(
                      onTap: _isPlacingOrder
                          ? null
                          : _confirmAndPlaceOrder, // Disable when loading
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: _isPlacingOrder
                              ? Ccolor.primary
                                  .withOpacity(0.6) // Dim color when disabled
                              : Ccolor.primary,
                        ),
                        height: 56,
                        width: size.width,
                        child: Center(
                          child: _isPlacingOrder
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                Ccolor.white),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      'Placing order...',
                                      style: TextStyle(
                                        color: Ccolor.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                )
                              : Text(
                                  'Place order',
                                  style: TextStyle(
                                    color: Ccolor.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  TextStyle _textStyle() => const TextStyle(
        color: Colors.black87,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      );

  Widget Carditem(CartItemModel item, Size size) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Image.asset(
            item.imageUrl,
            width: size.width * 0.25,
            height: size.height * 0.1,
            fit: BoxFit.cover,
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500)),
              Text(item.size,
                  style: TextStyle(color: Ccolor.grey, fontSize: 12)),
              Text('x ${item.quantity}', style: const TextStyle(fontSize: 14)),
            ],
          ),
          Expanded(child: SizedBox(width: 10)),
          Flexible(
            child: Container(
              width: size.width * 0.15,
              alignment: Alignment.center,
              child: Text(formatToIQDManual(item.price),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          Container(
            height: 120,
            alignment: Alignment.topCenter,
            child: IconButton(
              icon: const Icon(Icons.close, size: 17),
              onPressed: () {
                setState(() {
                  Data.data.remove(item);
                  data.remove(item);
                });
              },
            ),
          )
        ],
      ),
    );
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

  int totalprice() {
    return data.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  Future<void> _confirmAndPlaceOrder() async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirm Order"),
        content: const Text("Are you sure you want to place this order?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Place Order"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _placeOrder();
    }
  }

  Future<void> _placeOrder() async {
    // Prevent multiple clicks
    if (_isPlacingOrder) return;

    setState(() {
      _isPlacingOrder = true;
    });
    // _determinePosition();
    // print(permission);
    try {
      final Position userPosition = await _determinePosition();

      final orderId = DateTime.now().millisecondsSinceEpoch.toString();
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final userDoc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      final shopDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(data[0].shopid)
          .get();

      final userData = userDoc.data() ?? {};
      final shopData = shopDoc.data() ?? {};

      final items = data.map((e) => e.toMap()).toList();

      await FirebaseFirestore.instance.collection('orders').doc(orderId).set({
        'userName': userData['name'] ?? '',
        'userPhone': userData['phone'] ?? '',
        'shopName': data[0].shopname,
        'shopPhone': shopData['phone'] ?? '',
        'shopimage': data[0].shopimage,
        'shoplocation': shopData['location'],
        'userlocation': GeoPoint(userPosition.latitude, userPosition.longitude),
        'orderdAt': DateFormat('MMMM d, yyyy • h:mm a').format(DateTime.now()),
        'orderid': orderId,
        'userid': uid,
        'shopid': data[0].shopid,
        'items': items,
        'total': totalprice(),
        'note': noteController.text,
        'dliveryid': null,
        "timestamps": {
          "orderedAt":
              '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
          "Preparing": null,
          "pickedAt": null,
          "deliveredAt": null,
        },
        "status": "pending",
        "shopStatus": "pending",
        "deliveryStatus": "waiting",
      });

      await FirebaseFirestore.instance
          .collection('available_orders')
          .doc(orderId)
          .set({
        "shopId": data[0].shopid,
        "orderId": orderId,
        'customerlocation':
            GeoPoint(userPosition.latitude, userPosition.longitude),
        'shopname': data[0].shopname,
        "shopLocation": shopData['location'],
        "createdAt": DateTime.now().toIso8601String(),
        "total": totalprice(),
        "deliverycoast": 3000,
      });
      Data.data.clear();
      Navigator.push(
          context,
          CupertinoPageRoute(
            builder: (context) => order_tracking(orderId: orderId),
          ));
    } catch (e) {
      // Handle error - show snackbar or dialog
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to place order: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      // Reset loading state
      if (mounted) {
        setState(() {
          _isPlacingOrder = false;
        });
      }
    }
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied.');
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
