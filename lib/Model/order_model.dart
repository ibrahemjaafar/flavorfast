import 'package:hive/hive.dart';

part 'order_model.g.dart';

@HiveType(typeId: 3)
class OrderModel extends HiveObject {
  @HiveField(0)
  String userName;

  @HiveField(1)
  String userPhone;

  @HiveField(2)
  String shopName;

  @HiveField(3)
  String shopPhone;

  @HiveField(4)
  String shopImage;

  @HiveField(5)
  String userLocation;

  @HiveField(6)
  String orderedAt; // ISO8601 string

  @HiveField(7)
  String orderId;

  @HiveField(8)
  String userId;

  @HiveField(9)
  String shopId;

  @HiveField(10)
  List<dynamic> items; // Store as List<Map> or your item model

  @HiveField(11)
  double total;

  @HiveField(12)
  String note;

  @HiveField(13)
  String? deliveryId;

  @HiveField(14)
  OrderTimestamps timestamps;

  @HiveField(15)
  String status;

  @HiveField(16)
  String shopStatus;

  @HiveField(17)
  String deliveryStatus;

  OrderModel({
    required this.userName,
    required this.userPhone,
    required this.shopName,
    required this.shopPhone,
    required this.shopImage,
    required this.userLocation,
    required this.orderedAt,
    required this.orderId,
    required this.userId,
    required this.shopId,
    required this.items,
    required this.total,
    required this.note,
    required this.deliveryId,
    required this.timestamps,
    required this.status,
    required this.shopStatus,
    required this.deliveryStatus,
  });
}

@HiveType(typeId: 4)
class OrderTimestamps extends HiveObject {
  @HiveField(0)
  String orderedAt;

  @HiveField(1)
  String? preparing;

  @HiveField(2)
  String? pickedAt;

  @HiveField(3)
  String? deliveredAt;

  OrderTimestamps({
    required this.orderedAt,
    this.preparing,
    this.pickedAt,
    this.deliveredAt,
  });
}


