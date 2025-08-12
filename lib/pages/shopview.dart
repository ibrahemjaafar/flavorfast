import 'package:flavorfast/Model/shop_model.dart';
import 'package:flavorfast/ccolor.dart';
import 'package:flavorfast/pages/shopitemview.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Shopview extends StatefulWidget {
  List<ShopModel> shops;
  Shopview({required this.shops});

  @override
  State<Shopview> createState() => _ShopviewState();
}

class _ShopviewState extends State<Shopview> {
  int selectedindex = -1;
  List filter = ['Address', 'Name', 'Food'];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Shops',
          style: TextStyle(
              color: Color(0xff000000),
              fontSize: 17,
              fontWeight: FontWeight.w600),
        ),
      ),
      body: widget.shops.isEmpty
          ? Center(
              child: Text(
                'any shop dose not exsit',
                style: TextStyle(
                    color: Color(0xff000000),
                    fontSize: 20,
                    fontWeight: FontWeight.w400),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    width: double.infinity,
                    height: 40,
                    margin: EdgeInsets.only(top: 5),
                    child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: List.generate(
                            filter.length,
                            (index) => Container(
                                  padding: EdgeInsets.only(right: 10),
                                  child: ChoiceChip(
                                    label: Row(
                                      children: [
                                        Icon(
                                          index == 0
                                              ? Icons.location_on_outlined
                                              : index == 1
                                                  ? Icons.person_search_outlined
                                                  : Icons.fastfood_outlined,
                                          color: Color(0xff6C757D),
                                        ),
                                        Text(
                                          '${filter[index]}',
                                          style: TextStyle(
                                              color: Ccolor.black,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                    selected: selectedindex == index,
                                    backgroundColor: Colors.white,
                                    selectedColor: Ccolor.white,
                                    side: BorderSide(
                                        color: selectedindex == index
                                            ? Ccolor.primary
                                            : Ccolor.black),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(15)),
                                    onSelected: (value) {
                                      setState(() {
                                        if (index == selectedindex) {
                                          selectedindex = -1;
                                        } else {
                                          selectedindex = index;
                                        }
                                      });
                                    },
                                  ),
                                ))),
                  ),

                  // reverse: true,
                  // scrollDirection: Axis.vertical,
                  Expanded(
                    child: GridView.count(
                        mainAxisSpacing: 0,
                        crossAxisSpacing: 0,
                        crossAxisCount: 1,
                        childAspectRatio: 3,
                        children: shopfilter(selectedindex)
                            .map(
                              (e) => Carditem(e, size),
                            )
                            .toList()),
                  )
                ],
              ),
            ),
    ));
  }

  List<ShopModel> shopfilter(int index) {
    var x = List<ShopModel>.from(
        widget.shops); // Create a copy to avoid modifying original list
    if (index == 0) {
      return x; //..sort((a, b) => a.,);
    }
    if (index == 1) {
      return x
        ..sort(
          (a, b) => a.shopName.compareTo(b.shopName),
        );
    }
    if (index == 0) {
      return x; //..sort((a, b) => a.,);
    }
    return x;
  }

  Widget Carditem(ShopModel item, Size size) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            CupertinoDialogRoute(
                builder: (context) => Shopitemview(
                      shop: item,
                    ),
                context: context));
      },
      child: Container(
        margin: EdgeInsets.only(top: 10),
        child: Row(
          children: [
            Image.asset(
              item.imageUrl,
              width: size.width * 0.3,
              height: size.height * 0.12,
            ),
            SizedBox(
              width: size.width * 0.01,
            ),
            Text(
              item.shopName,
              style: TextStyle(),
            ),
            SizedBox(
              width: size.width * 0.4,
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
    );
  }
}
