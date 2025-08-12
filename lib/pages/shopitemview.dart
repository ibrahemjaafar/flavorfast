import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flavorfast/Model/item_model.dart';
import 'package:flavorfast/Model/shop_model.dart';
import 'package:flavorfast/pages/itemview.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Shopitemview extends StatefulWidget {
  ShopModel shop;
  Shopitemview({super.key, required this.shop});

  @override
  State<Shopitemview> createState() => _ShopitemviewState();
}

class _ShopitemviewState extends State<Shopitemview> {
  late List<ItemModel> items = widget.shop.items;

  // FIX: initState is now a synchronous void method.
  @override
  void initState() {
    super.initState();
    // Call the asynchronous method from initState without await.
    inc();
  }

  Future<void> inc() async {
    final shopRef =
        FirebaseFirestore.instance.collection('shops').doc(widget.shop.shopid);

    await shopRef.update({
      'view': FieldValue.increment(1),
    }).catchError((error) {
      // Handle any errors here.
      print("Failed to update views:${widget.shop.shopid} $error");
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
        child: Scaffold(
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back)),
            ],
          ),
          SizedBox(
            height: size.height * 0.02,
          ),
          SizedBox(
            width: size.width,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  widget.shop.imageUrl,
                  width: 90,
                  height: 90,
                ),
              ],
            ),
          ),
          SizedBox(
            width: size.width,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.shop.shopName,
                  style: TextStyle(
                      color: Color(0xff000000),
                      fontSize: 25,
                      fontWeight: FontWeight.w400),
                )
              ],
            ),
          ),
          Expanded(
            child: ListView(
                scrollDirection: Axis.vertical,
                children: widget.shop.categories
                    .map(
                      (e) => groupCarditem(e, size),
                    )
                    .toList()),
          )
        ],
      ),
    ));
  }

  Widget groupCarditem(String category, Size size) {
    final categoryItems =
        items.where((item) => item.category == category).toList();

    if (categoryItems.isEmpty)
      return SizedBox(); // Skip if no items in category

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            category,
            style: const TextStyle(
                color: Color(0xff000000),
                fontSize: 16,
                fontWeight: FontWeight.w600),
          ),
          Column(
            children:
                categoryItems.map((item) => Carditem(item, size)).toList(),
          )
        ],
      ),
    );
  }

  Widget Carditem(ItemModel item, Size size) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            CupertinoPageRoute(
              builder: (context) => Itemview(
                item: item,
                shop: widget.shop,
              ),
            ));
      },
      child: Container(
        margin: EdgeInsets.only(top: 10),
        child: SizedBox(
          width: size.width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(
                item.imageUrl,
                width: size.width * 0.3,
                height: size.height * 0.12,
              ),
              SizedBox(
                width: size.width * 0.01,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.shop.shopName,
                    style: TextStyle(
                        color: Color(0xffAAAAAA),
                        fontSize: 12,
                        fontWeight: FontWeight.w400),
                  ),
                  Text(
                    item.name,
                    style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 14,
                        fontWeight: FontWeight.w400),
                  ),
                  Text(
                    formatToIQDManual(item.price),
                    style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 16,
                        fontWeight: FontWeight.w400),
                  ),
                ],
              ),
              SizedBox(
                width: size.width * 0.3,
              ),
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: Color(0xffF5F5F5)),
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  static String formatToIQDManual(int amount) {
    String numStr = amount.toString();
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
