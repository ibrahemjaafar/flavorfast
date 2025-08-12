import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flavorfast/Auth/welcome.dart';
import 'package:flavorfast/Model/firestore_sync_service.dart';
import 'package:flavorfast/Model/item_model.dart';
import 'package:flavorfast/Model/order_model.dart';
import 'package:flavorfast/Model/shop_model.dart';

import 'package:flavorfast/ccolor.dart';
import 'package:flavorfast/pages/cards.dart';
import 'package:flavorfast/pages/history.dart';
import 'package:flavorfast/pages/home.dart';
import 'package:flavorfast/pages/profile.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await Hive.initFlutter();
  Hive.registerAdapter(ItemModelAdapter());
  Hive.registerAdapter(ShopModelAdapter());
  await Hive.deleteBoxFromDisk('shop');
  await Hive.openBox<ShopModel>('shop');
  Hive.registerAdapter(OrderModelAdapter());
  Hive.registerAdapter(OrderTimestampsAdapter());
  await Hive.deleteBoxFromDisk('orders');
  await Hive.openBox<OrderModel>('orders');
  FirestoreSyncService.startListeners();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.light(
          background: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: FirebaseAuth.instance.currentUser == null
          ? Welcome()
          : BottomNavigation(),
    );
  }
}

class BottomNavigation extends StatefulWidget {
  static int pageindex = 0;

  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  List pages = [Home(), Cards(), History(), Profile()];
  void pagechanger(int index) {
    setState(() {
      BottomNavigation.pageindex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    @override
    void initState() {
      super.initState();
      // fetchAndCacheShops();
      // listenToOrders();
    }

    Size size = MediaQuery.of(context).size;

    return SafeArea(
        child: Scaffold(
      appBar: BottomNavigation.pageindex == 3
          ? null
          : AppBar(
              surfaceTintColor: Ccolor.white,
              backgroundColor: Ccolor.white,
              toolbarHeight: size.height * 0.1,
              centerTitle: true,
              title: SvgPicture.asset(
                width: 74,
                height: 74,
                'assets/images/logo.svg',
                fit: BoxFit.contain,
              ),
            ),
      drawer: Drawer(
        surfaceTintColor: Ccolor.white,
        child: Profile(),
      ),
      body: pages.elementAt(BottomNavigation.pageindex),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
              icon: Icon(BottomNavigation.pageindex == 0
                  ? Icons.home
                  : Icons.home_outlined),
              label: 'home'),
          BottomNavigationBarItem(
              icon: Icon(BottomNavigation.pageindex == 1
                  ? Icons.shopping_cart
                  : Icons.shopping_cart_outlined),
              label: 'orders'),
          BottomNavigationBarItem(
              icon: Icon(BottomNavigation.pageindex != 2
                  ? Icons.library_books_outlined
                  : Icons.library_books_rounded),
              label: 'history'),
          BottomNavigationBarItem(
              icon: Icon(BottomNavigation.pageindex == 3
                  ? Icons.person
                  : Icons.person_outline),
              label: 'profile'),
        ],
        selectedItemColor: Ccolor.black,
        currentIndex: BottomNavigation.pageindex,
        unselectedItemColor: Ccolor.black.withOpacity(0.4),
        onTap: pagechanger,
      ),
    ));
  }

  Future<void> fetchAndCacheShops() async {
    Hive.box<ShopModel>('shop');
    FirebaseFirestore.instance
        .collection('shops')
        .snapshots()
        .listen((snapshot) async {
      final shopBox = Hive.box<ShopModel>('shop');

      for (final doc in snapshot.docs) {
        final data = doc.data();

        final geoPoint = data['location'];
        final latitude = geoPoint is GeoPoint ? geoPoint.latitude : 0.0;
        final longitude = geoPoint is GeoPoint ? geoPoint.longitude : 0.0;

        final List<ItemModel> items = [];
        if (data['items'] != null) {
          final itemsList = List.from(data['items']);
          for (final item in itemsList) {
            final itemData = Map<String, dynamic>.from(item);
            items.add(ItemModel(
              name: itemData['name']?.toString() ?? '',
              price: (itemData['price'] ?? 0),
              description: itemData['description']?.toString() ?? '',
              imageUrl: itemData['imageUrl']?.toString() ?? '',
              category: itemData['category']?.toString() ?? '',
              isAvailable: itemData['isAvailable'] ?? true,
              size: itemData['size'] ?? '',
              shopid: itemData['shopid'] ?? '',
            ));
          }
        }

        final shop = ShopModel(
          shopName: data['name']?.toString() ?? '',
          latitude: latitude,
          longitude: longitude,
          ownerId: data['ownerId']?.toString() ?? '',
          openStatus: data['openStatus'] ?? false,
          categories: List<String>.from(data['categories'] ?? []),
          items: items,
          imageUrl: data['image']?.toString() ?? '',
          shopid: data['shopid']?.toString() ?? '',
          view: data['view'] ?? 0,
        );

        await shopBox.put(doc.id, shop);
      }
    });
    // for (final doc in querySnapshot.docs) {
    //   final data = doc.data();

    //   final geoPoint = data['location'];
    //   final latitude = geoPoint is GeoPoint ? geoPoint.latitude : 0.0;
    //   final longitude = geoPoint is GeoPoint ? geoPoint.longitude : 0.0;

    //   // Convert items to List<ItemModel>
    //   final List<ItemModel> items = [];
    //   if (data['items'] != null) {
    //     final itemsList = List.from(data['items']);
    //     for (final item in itemsList) {
    //       final itemData = Map<String, dynamic>.from(item);
    //       items.add(ItemModel(
    //         name: itemData['name']?.toString() ?? '',
    //         price: (itemData['price'] ?? 0),
    //         description: itemData['description']?.toString() ?? '',
    //         imageUrl: itemData['imageUrl']?.toString() ?? '',
    //         category: itemData['category']?.toString() ?? '',
    //         isAvailable: itemData['isAvailable'] ?? true,
    //         size: itemData['size'] ?? '',
    //         shopid: itemData['shopid'] ?? '',
    //       ));
    //     }
    //   }

    //   final shop = ShopModel(
    //       shopName: data['name']?.toString() ?? '',
    //       latitude: latitude,
    //       longitude: longitude,
    //       ownerId: data['ownerId']?.toString() ?? '',
    //       openStatus: data['openStatus'] ?? false,
    //       categories: List<String>.from(data['categories'] ?? []),
    //       items: items,
    //       imageUrl: data['image']?.toString() ?? '',
    //       shopid: data['shopid']?.toString() ?? '');

    //   await shopBox.put(doc.id, shop);
    // }
  }

  // void listenToOrders() {
  //   Hive.box<OrderModel>('orders').clear();
  //   final orderBox = Hive.box<OrderModel>('orders');

  //   FirebaseFirestore.instance
  //       .collection('orders')
  //       .snapshots()
  //       .listen((snapshot) async {
  //     for (final doc in snapshot.docs) {
  //       final data = doc.data();

  //       final Map<String, dynamic> timestampsMap =
  //           Map<String, dynamic>.from(data['timestamps'] ?? {});

  //       final OrderTimestamps timestamps = OrderTimestamps(
  //         orderedAt: timestampsMap['orderedAt']?.toString() ?? '',
  //         preparing: timestampsMap['Preparing']?.toString(),
  //         pickedAt: timestampsMap['pickedAt']?.toString(),
  //         deliveredAt: timestampsMap['deliveredAt']?.toString(),
  //       );

  //       final List<dynamic> itemsList = List.from(data['items'] ?? []);

  //       final order = OrderModel(
  //         userName: data['userName']?.toString() ?? '',
  //         userPhone: data['userPhone']?.toString() ?? '',
  //         shopName: data['shopName']?.toString() ?? '',
  //         shopPhone: data['shopPhone']?.toString() ?? '',
  //         shopImage: data['shopimage']?.toString() ?? '',
  //         userLocation: data['userlocation']?.toString() ?? '',
  //         orderedAt: data['orderdAt']?.toString() ?? '',
  //         orderId: data['orderid']?.toString() ?? '',
  //         userId: data['userid']?.toString() ?? '',
  //         shopId: data['shopid']?.toString() ?? '',
  //         items: itemsList,
  //         total: (data['total'] ?? 0).toDouble(),
  //         note: data['note']?.toString() ?? '',
  //         deliveryId: data['dliveryid']?.toString(),
  //         timestamps: timestamps,
  //         status: data['status']?.toString() ?? 'pending',
  //         shopStatus: data['shopStatus']?.toString() ?? 'pending',
  //         deliveryStatus: data['deliveryStatus']?.toString() ?? 'waiting',
  //       );

  //       await orderBox.put(doc.id, order);
  //     }
  //   });
  // }
}
