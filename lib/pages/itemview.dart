import 'package:flavorfast/Model/card_item_model.dart';
import 'package:flavorfast/Model/item_model.dart';
import 'package:flavorfast/Model/shop_model.dart';
import 'package:flavorfast/ccolor.dart';
import 'package:flavorfast/data/data.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Itemview extends StatefulWidget {
  ItemModel item;
  ShopModel shop;
  Itemview({super.key, required this.item, required this.shop});

  @override
  State<Itemview> createState() => _ItemviewState();
}

class _ItemviewState extends State<Itemview> {
  int numofitem = 1; // Initialize with default value
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    // Find matching item and set quantity
    for (var element in Data.data) {
      if (element.name == widget.item.name &&
          element.imageUrl == widget.item.imageUrl &&
          element.price == widget.item.price &&
          element.category == widget.item.category) {
        numofitem = element.quantity;
        break; // Exit loop once match is found
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: size.height * 0.01,
            ),
            SizedBox(
              width: size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.item.name,
                    style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 25,
                        fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    widget.item.imageUrl,
                    width: 220,
                    height: 220,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: size.height * 0.01,
            ),
            SizedBox(
              width: size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    formatToIQDManual(widget.item.price),
                    style: TextStyle(
                        color: Ccolor.primary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    width: size.width * 0.02,
                  ),
                  Container(
                    alignment: Alignment.center,
                    width: 45,
                    height: 25,
                    decoration: BoxDecoration(
                        color: Ccolor.primary,
                        borderRadius: BorderRadius.circular(45)),
                    child: Text(
                      widget.item.category,
                      style: TextStyle(
                          color: Ccolor.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: size.height * 0.02,
            ),
            Text(
              'Description',
              style: TextStyle(
                  color: Ccolor.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600),
            ),
            SizedBox(
              height: size.height * 0.02,
            ),
            Container(
              margin: EdgeInsets.only(left: 10),
              child: Flexible(
                child: SizedBox(
                  width: size.width * 0.7,
                  child: Text(
                    widget.item.description,
                    style: TextStyle(
                        color: Ccolor.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: size.height * 0.02,
            ),
            SizedBox(
              width: size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        if (numofitem != 1) {
                          numofitem--;
                        }
                      });
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          border:
                              Border.all(color: Color(0xffCBD5E0), width: 2)),
                      child: Icon(
                        Icons.remove,
                        color: Color(0xff718096),
                        size: 30,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: size.width * 0.05,
                  ),
                  Container(
                      alignment: Alignment.center,
                      width: 80,
                      height: 40,
                      decoration: BoxDecoration(
                          color: Color(0xffF7FAFC),
                          borderRadius: BorderRadius.circular(10),
                          border:
                              Border.all(color: Color(0xffE2E8F0), width: 2)),
                      child: Text(
                        numofitem.toString(),
                        style: TextStyle(
                            color: Ccolor.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      )),
                  SizedBox(
                    width: size.width * 0.05,
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        if (numofitem < 15) {
                          numofitem++;
                        }
                      });
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          border:
                              Border.all(color: Color(0xffCBD5E0), width: 2)),
                      child: Icon(
                        Icons.add,
                        color: Color(0xff718096),
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: size.height * 0.05,
            ),
            SizedBox(
              width: size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      _handleAddToCart();
//                       if (Data.data.isNotEmpty &&
//                           Data.data.any((element) =>
//                               element.shopid != widget.item.shopid)) {
//                         showDialog(
//                           context: context,
//                           builder: (BuildContext context) {
//                             return AlertDialog(
//                               title: Text("Different Shop"),
//                               content: Text(
//                                   "Your cart contains items from a different shop. You can only order from one shop at a time."),
//                               actions: [
//                                 TextButton(
//                                   onPressed: () => Navigator.of(context).pop(),
//                                   child: Text("Cancel"),
//                                 ),
//                                 TextButton(
//                                   onPressed: () {
//                                     Data.data.clear(); // Clear existing cart
//                                     Navigator.of(context).pop();

//                                     // Add the new item after clearing cart
//                                     Data.data.add(CartItemModel.fromMap({
//                                       'name': widget.item.name,
//                                       'price': widget.item.price,
//                                       'imageUrl': widget.item.imageUrl,
//                                       'quantity': numofitem,
//                                       'category': widget.item.category,
//                                       'size': widget.item.size,
//                                       'shopid': widget.item.shopid,
//                                       'shopname': widget.shop.shopName,
//                                       'shopimage': widget.shop.imageUrl
//                                     }));

//                                     // Show success message
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       SnackBar(
//                                         content: Text(
//                                             "Cart cleared and item added successfully!"),
//                                         backgroundColor: Colors.green,
//                                       ),
//                                     );
//                                   },
//                                   child: Text("Clear Cart & Add Item"),
//                                 ),
//                               ],
//                             );
//                           },
//                         );
//                         return; // Exit without adding item
//                       }

// // Find if item already exists (same item from same shop)
//                       int existingIndex = -1;
//                       for (int i = 0; i < Data.data.length; i++) {
//                         if (Data.data[i].name == widget.item.name &&
//                             Data.data[i].imageUrl == widget.item.imageUrl &&
//                             Data.data[i].price == widget.item.price &&
//                             Data.data[i].category == widget.item.category &&
//                             Data.data[i].shopid == widget.item.shopid) {
//                           // Added shopid check
//                           existingIndex = i;
//                           break;
//                         }
//                       }

//                       if (existingIndex != -1) {
//                         // Update existing item quantity
//                         Data.data[existingIndex] = CartItemModel.fromMap({
//                           'name': widget.item.name,
//                           'price': widget.item.price,
//                           'imageUrl': widget.item.imageUrl,
//                           'quantity': numofitem,
//                           'category': widget.item.category,
//                           'size': widget.item.size,
//                           'shopid': widget.item.shopid,
//                           'shopname': widget.shop.shopName,
//                           'shopimage': widget.shop.imageUrl
//                         });

//                         // Show update message
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text("Item quantity updated in cart!"),
//                             backgroundColor: Colors.blue,
//                           ),
//                         );
//                       } else {
//                         // Add new item
//                         Data.data.add(CartItemModel.fromMap({
//                           'name': widget.item.name,
//                           'price': widget.item.price,
//                           'imageUrl': widget.item.imageUrl,
//                           'quantity': numofitem,
//                           'category': widget.item.category,
//                           'size': widget.item.size,
//                           'shopid': widget.item.shopid,
//                           'shopname': widget.shop.shopName,
//                           'shopimage': widget.shop.imageUrl
//                         }));

//                         // Show success message
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text("Item added to cart successfully!"),
//                             backgroundColor: Colors.green,
//                           ),
//                         );
//                       }
                    },
                    child: _isLoading
                        ? Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Ccolor.primary),
                            height: 40,
                            width: size.width * 0.5,
                            child: Center(
                                child: CircularProgressIndicator(
                              color: Ccolor.white,
                            )),
                          )
                        : Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Ccolor.primary),
                            height: 40,
                            width: size.width * 0.5,
                            child: Center(
                                child: Text(
                              'Add to the Card',
                              style: TextStyle(
                                  color: Ccolor.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            )),
                          ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    ));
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

  Future<void> _handleAddToCart() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    await Future.delayed(Duration(milliseconds: 500)); // simulate delay

    if (Data.data.isNotEmpty &&
        Data.data.any((element) => element.shopid != widget.item.shopid)) {
      setState(() {
        _isLoading = false;
      });

      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Different Shop"),
            content: Text(
                "Your cart contains items from a different shop. You can only order from one shop at a time."),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  Data.data.clear();
                  Navigator.of(context).pop();

                  Data.data.add(CartItemModel.fromMap({
                    'name': widget.item.name,
                    'price': widget.item.price,
                    'imageUrl': widget.item.imageUrl,
                    'quantity': numofitem,
                    'category': widget.item.category,
                    'size': widget.item.size,
                    'shopid': widget.item.shopid,
                    'shopname': widget.shop.shopName,
                    'shopimage': widget.shop.imageUrl
                  }));

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content:
                          Text("Cart cleared and item added successfully!"),
                      backgroundColor: Colors.green,
                      duration: Duration(milliseconds: 300),
                    ),
                  );
                  setState(() {
                    _isLoading = false;
                  });
                },
                child: Text("Clear Cart & Add Item"),
              ),
            ],
          );
        },
      );

      return;
    }

    int existingIndex = -1;
    for (int i = 0; i < Data.data.length; i++) {
      if (Data.data[i].name == widget.item.name &&
          Data.data[i].imageUrl == widget.item.imageUrl &&
          Data.data[i].price == widget.item.price &&
          Data.data[i].category == widget.item.category &&
          Data.data[i].shopid == widget.item.shopid) {
        existingIndex = i;
        break;
      }
    }

    if (existingIndex != -1) {
      Data.data[existingIndex] = CartItemModel.fromMap({
        'name': widget.item.name,
        'price': widget.item.price,
        'imageUrl': widget.item.imageUrl,
        'quantity': numofitem,
        'category': widget.item.category,
        'size': widget.item.size,
        'shopid': widget.item.shopid,
        'shopname': widget.shop.shopName,
        'shopimage': widget.shop.imageUrl
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Item quantity updated in cart!"),
          backgroundColor: Colors.blue,
          duration: Duration(milliseconds: 300),
        ),
      );
    } else {
      Data.data.add(CartItemModel.fromMap({
        'name': widget.item.name,
        'price': widget.item.price,
        'imageUrl': widget.item.imageUrl,
        'quantity': numofitem,
        'category': widget.item.category,
        'size': widget.item.size,
        'shopid': widget.item.shopid,
        'shopname': widget.shop.shopName,
        'shopimage': widget.shop.imageUrl
      }));

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Item added to cart successfully!"),
          backgroundColor: Colors.green,
          duration: Duration(milliseconds: 300),
        ),
      );
    }

    setState(() {
      _isLoading = false;
    });
  }
}
