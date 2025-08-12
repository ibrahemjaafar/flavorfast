import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flavorfast/Model/card_item_model.dart';
import 'package:flavorfast/Model/order_model.dart';
import 'package:flavorfast/ccolor.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Deliverditemview extends StatelessWidget {
  OrderModel item;
  Deliverditemview({super.key, required this.item});
  FirebaseFirestore instance = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Order Detail',
              style:
                  const TextStyle(fontSize: 17, fontWeight: FontWeight.w400)),
        ),
        body: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.only(top: 10, left: 20),
                  alignment: Alignment.topLeft,
                  width: size.width,
                  height: size.height * 0.14,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(size.width * 0.04),
                    border: Border.all(width: 2, color: Color(0xffE0E0E0)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text('Order # ${item.orderId} ',
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          Expanded(child: SizedBox()),
                          Container(
                            width: 80,
                            height: 25,
                            decoration: BoxDecoration(
                                color: Color(0xff10B981),
                                borderRadius: BorderRadius.circular(25)),
                            alignment: Alignment.center,
                            child: Text(
                              item.status,
                              style:
                                  TextStyle(color: Ccolor.white, fontSize: 11),
                            ),
                          ),
                          SizedBox(width: 10)
                        ],
                      ),
                      Row(
                        children: [
                          SizedBox(width: 10),
                          Text(item.orderedAt,
                              style: TextStyle(
                                  color: Color(0xff666666),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400)),
                          Expanded(child: SizedBox()),
                          Column(
                            children: [
                              Text('Delivered in',
                                  style: TextStyle(
                                      color: Color(0xff666666),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400)),
                              Text('28 mins',
                                  style: TextStyle(
                                      // color: Color(0xff666666),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                          SizedBox(width: 15)
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: size.height * 0.01,
                ),
                Container(
                  padding: EdgeInsets.only(top: 10, left: 20),
                  alignment: Alignment.topLeft,
                  width: size.width,
                  height: size.height * 0.12,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(size.width * 0.04),
                    border: Border.all(width: 2, color: Color(0xffE0E0E0)),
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
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Delivery Address',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          SizedBox(
                            height: 5,
                          ),
                          Text('Ankawa Street',
                              style: TextStyle(
                                  color: Color(0xff666666),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400)),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 5,
                ),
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
                    item.items.length,
                    (index) => Carditem(
                        CartItemModel.fromMap(item.items[index]), size),
                  ),
                ),
                SizedBox(
                  height: size.height * 0.01,
                ),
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
                    Text('Subtotal (${item.items.length})',
                        style: _textStyle()),
                    const Spacer(),
                    Text(formatToIQDManual(totalprice()), style: _textStyle()),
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
              ],
            )));
  }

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

  TextStyle _textStyle() => const TextStyle(
        color: Colors.black87,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      );
  int totalprice() {
    List<CartItemModel> a = [];
    for (var i = 0; i < item.items.length; i++) {
      a.add(CartItemModel.fromMap(item.items[i]));
    }
    return a.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }
}
