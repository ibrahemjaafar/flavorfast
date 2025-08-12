
import 'package:hive/hive.dart';
import 'item_model.dart';

part 'shop_model.g.dart';

@HiveType(typeId: 1)
class ShopModel {
  @HiveField(0)
  final String shopName;

  @HiveField(1)
  final double latitude;

  @HiveField(2)
  final double longitude;

  @HiveField(3)
  final String ownerId;

  @HiveField(4)
  final bool openStatus;

  @HiveField(5)
  final List<String> categories;

  @HiveField(6)
  final List<ItemModel> items;

  @HiveField(7)
  final String imageUrl; // ✅ Add this
  @HiveField(8)
  final String shopid; // ✅ Add this
  @HiveField(9)
  final int view;
    ShopModel({
    required this.shopName,
    required this.latitude,
    required this.longitude,
    required this.ownerId,
    required this.openStatus,
    required this.categories,
    required this.items,
    required this.imageUrl, 
    required this.shopid,
    required this.view
  });

  factory ShopModel.fromJson(Map<String, dynamic> json) {
    return ShopModel(
      shopName: json['shopName'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      categories: List<String>.from(json['categories'] ?? []),
      latitude: 0,
      longitude: 0,
      ownerId: json['ownerId'],
      openStatus: true,
      items: json['items'],
      shopid: json['shopid'],
      view: json['view'],
    );
  }
}
