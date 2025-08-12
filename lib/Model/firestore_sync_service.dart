import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../Model/shop_model.dart';
import '../Model/order_model.dart';
import '../Model/item_model.dart';

class FirestoreSyncService {
  static void startListeners() {
    _listenToShops();
    _listenToOrders();
  }

  static void _listenToShops() {
    final shopBox = Hive.box<ShopModel>('shop');

    FirebaseFirestore.instance
        .collection('shops')
        .snapshots()
        .listen((snapshot) {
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

        shopBox.put(doc.id, shop);
      }
    });
  }

  static void _listenToOrders() {
    final orderBox = Hive.box<OrderModel>('orders');

    FirebaseFirestore.instance
        .collection('orders')
        .snapshots()
        .listen((snapshot) {
      for (final doc in snapshot.docs) {
        final data = doc.data();

        final timestampsMap =
            Map<String, dynamic>.from(data['timestamps'] ?? {});
        final timestamps = OrderTimestamps(
          orderedAt: timestampsMap['orderedAt']?.toString() ?? '',
          preparing: timestampsMap['Preparing']?.toString(),
          pickedAt: timestampsMap['pickedAt']?.toString(),
          deliveredAt: timestampsMap['deliveredAt']?.toString(),
        );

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
          items: List.from(data['items'] ?? []),
          total: (data['total'] ?? 0).toDouble(),
          note: data['note']?.toString() ?? '',
          deliveryId: data['dliveryid']?.toString(),
          timestamps: timestamps,
          status: data['status']?.toString() ?? 'pending',
          shopStatus: data['shopStatus']?.toString() ?? 'pending',
          deliveryStatus: data['deliveryStatus']?.toString() ?? 'waiting',
        );

        orderBox.put(doc.id, order);
      }
    });
  }
}
