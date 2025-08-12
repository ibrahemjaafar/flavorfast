import 'package:flavorfast/Model/shop_model.dart';
import 'package:flavorfast/pages/shopitemview.dart';
import 'package:flavorfast/pages/shopview.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool switchValue = false;
  bool checkboxValue = false;
  double sliderValue = 50.0;
  String? radioValue = 'option1';
  String selectedItem = 'Apple';

  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<SlideData> slides = [
    SlideData(
      title: 'Pizza',
      imageUrl: 'assets/images/pizza.jpg',
    ),
    SlideData(
      title: 'Burger',
      imageUrl: 'assets/images/pizza.jpg',
    ),
    SlideData(
      title: 'Pasta',
      imageUrl: 'assets/images/pizza.jpg',
    ),
    SlideData(
      title: 'Salad',
      imageUrl: 'assets/images/pizza.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
        child: Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              // Stack(
              //   children: [
              //     Container(
              //       margin: EdgeInsets.only(left: 8),
              //       child: Align(
              //           heightFactor: 1.5,
              //           alignment: Alignment.centerLeft,
              //           child: IconButton(
              //             onPressed: () {},
              //             icon: Icon(
              //               Icons.menu,
              //               color: Colors.black,
              //             ),
              //             iconSize: 30,
              //           )),
              //     ),
              //     Align(
              //       alignment: Alignment.center,
              //       child: SvgPicture.asset(
              //         width: 74,
              //         height: 74,
              //         'assets/images/logo.svg',
              //         fit: BoxFit.contain,
              //       ),
              //     ),
              //   ],
              // ),
              // SizedBox(
              //   height: 6,
              // ),
              TextField(
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, color: Color(0xff828282)),
                    hintStyle: TextStyle(color: Color(0xff828282)),
                    hintText: 'Search',
                    enabledBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(width: 0, color: Color(0xffF5F5F5)),
                        borderRadius: BorderRadius.circular(15)),
                    focusedBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(width: 0, color: Color(0xffF5F5F5)),
                        borderRadius: BorderRadius.circular(15)),
                    filled: true,
                    fillColor: Color(0xffF5F5F5)),
              ),
              SizedBox(height: 5),

              // Slideshow Component
              Container(
                margin: EdgeInsets.only(left: 5, right: 5),
                width: double.infinity,
                height: size.height * 0.23,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      // PageView for slides
                      PageView.builder(
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                        itemCount: slides.length,
                        itemBuilder: (context, index) {
                          return Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(slides[index].imageUrl),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    // ignore: deprecated_member_use
                                    Colors.black.withOpacity(0.7),
                                  ],
                                ),
                              ),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: EdgeInsets.all(20),
                                  child: Text(
                                    slides[index].title,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      // Dot indicators
                      Positioned(
                        bottom: 15,
                        left: size.width * 0.4,
                        child: Row(
                          children: List.generate(
                            slides.length,
                            (index) => Container(
                              margin: EdgeInsets.only(right: 8),
                              width: _currentIndex == index ? 8 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: _currentIndex == index
                                    ? Colors.white
                                    // ignore: deprecated_member_use
                                    : Colors.white.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 5),

              Row(
                children: [
                  Text(
                    'Categories',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  // SizedBox(
                  //   width: 5,
                  // ),
                  // Container(
                  //   width: 20,
                  //   height: 20,
                  //   decoration: BoxDecoration(
                  //       borderRadius: BorderRadius.all(Radius.circular(20)),
                  //       color: Color(0xffF5F5F5)),
                  //   child: Icon(
                  //     Icons.arrow_forward_ios,
                  //     size: 14,
                  //   ),
                  // )
                ],
              ),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {
                        final shopBox = Hive.box<ShopModel>('shop');
                        List<ShopModel> shops = shopBox.values.toList();
                        shops = shops
                            .where(
                              (element) => element.categories.contains('Pizza'),
                            )
                            .toList();
                        Navigator.push(
                            context,
                            CupertinoDialogRoute(
                                builder: (context) => Shopview(
                                      shops: shops,
                                    ),
                                context: context));

                        // Navigator.push(
                        //     context,
                        //     CupertinoPageRoute(
                        //       builder: (context) => CupertinoWidgetsDemo(),
                        //     ));
                        // print(size.height);
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/pizza1.png',
                            width: size.width * 0.3,
                            height: size.height * 0.12,
                          ),
                          Text(
                            'Pizza',
                            style: TextStyle(),
                          )
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        final shopBox = Hive.box<ShopModel>('shop');
                        List<ShopModel> shops = shopBox.values.toList();
                        shops = shops
                            .where(
                              (element) =>
                                  element.categories.contains('Burger'),
                            )
                            .toList();
                        Navigator.push(
                            context,
                            CupertinoDialogRoute(
                                builder: (context) => Shopview(
                                      shops: shops,
                                    ),
                                context: context));
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/burger.png',
                            width: size.width * 0.3,
                            height: size.height * 0.12,
                          ),
                          Text(
                            'Burger',
                            style: TextStyle(),
                          )
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        final shopBox = Hive.box<ShopModel>('shop');
                        List<ShopModel> shops = shopBox.values.toList();
                        shops = shops
                            .where(
                              (element) =>
                                  element.categories.contains('Shawarma'),
                            )
                            .toList();
                        Navigator.push(
                            context,
                            CupertinoDialogRoute(
                                builder: (context) => Shopview(
                                      shops: shops,
                                    ),
                                context: context));
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/shawarma.png',
                            width: size.width * 0.3,
                            height: size.height * 0.12,
                          ),
                          Text(
                            'Shawarma',
                            style: TextStyle(),
                          )
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        final shopBox = Hive.box<ShopModel>('shop');
                        List<ShopModel> shops = shopBox.values.toList();
                        shops = shops
                            .where(
                              (element) =>
                                  element.categories.contains('Chicken'),
                            )
                            .toList();
                        Navigator.push(
                            context,
                            CupertinoDialogRoute(
                                builder: (context) => Shopview(
                                      shops: shops,
                                    ),
                                context: context));
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/chicken.png',
                            width: size.width * 0.3,
                            height: size.height * 0.12,
                          ),
                          Text(
                            'Chicken',
                            style: TextStyle(),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 5),

              Row(
                children: [
                  Text(
                    'All Shops and Discounts',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  // SizedBox(
                  //   width: 5,
                  // ),
                  // Container(
                  //   width: 20,
                  //   height: 20,
                  //   decoration: BoxDecoration(
                  //       borderRadius: BorderRadius.all(Radius.circular(20)),
                  //       color: Color(0xffF5F5F5)),
                  //   child: Icon(
                  //     Icons.arrow_forward_ios,
                  //     size: 14,
                  //   ),
                  // )
                ],
              ),
              SizedBox(height: 5),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      final shopBox = Hive.box<ShopModel>('shop');
                      List<ShopModel> shops = shopBox.values.toList();

                      Navigator.push(
                          context,
                          CupertinoDialogRoute(
                              builder: (context) => Shopview(
                                    shops: shops,
                                  ),
                              context: context));
                    },
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/images/shops.jpg',
                          width: size.width * 0.3,
                          height: size.height * 0.12,
                        ),
                        Text(
                          'Shops',
                          style: TextStyle(),
                        )
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/images/discounts.jpg',
                          width: size.width * 0.3,
                          height: size.height * 0.12,
                        ),
                        Text(
                          'Discounts',
                          style: TextStyle(),
                        )
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 5),

              Row(
                children: [
                  Text(
                    'Most Viewed Shop',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  // SizedBox(
                  //   width: 5,
                  // ),
                  // Container(
                  //   width: 20,
                  //   height: 20,
                  //   decoration: BoxDecoration(
                  //       borderRadius: BorderRadius.all(Radius.circular(20)),
                  //       color: Color(0xffF5F5F5)),
                  //   child: Icon(
                  //     Icons.arrow_forward_ios,
                  //     size: 14,
                  //   ),
                  // )
                ],
              ),
              ValueListenableBuilder<Box<ShopModel>>(
                valueListenable: Hive.box<ShopModel>('shop').listenable(),
                builder: (context, box, _) {
                  List<ShopModel> shops = box.values.toList()
                    ..sort((a, b) => b.view
                        .compareTo(a.view)); // Sort by rating (highest first)

                  shops = shops.take(3).toList();

                  if (shops.isEmpty) {
                    return const Text("No shops available.");
                  }

                  return Column(
                    children: shops.map((shop) => mshop(shop, size)).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    ));
  }

  Widget mshop(ShopModel shop, Size size) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            CupertinoPageRoute(
              builder: (context) => Shopitemview(shop: shop),
            ));
      },
      child: Container(
        margin: EdgeInsets.only(top: 10),
        child: Row(
          children: [
            Image.asset(
              // 'assets/images/hipizza.png',
              shop.imageUrl,
              width: size.width * 0.3,
              height: size.height * 0.12,
            ),
            SizedBox(width: size.width * 0.01),
            Expanded(
              child: Text(
                shop.shopName,
                style: TextStyle(fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                color: Color(0xffF5F5F5),
              ),
              child: Icon(Icons.arrow_forward_ios, size: 14),
            ),
          ],
        ),
      ),
    );
  }
}

class SlideData {
  final String title;
  final String imageUrl;

  SlideData({
    required this.title,
    required this.imageUrl,
  });
}
