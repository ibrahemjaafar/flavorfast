// ignore: depend_on_referenced_packages
import 'package:hive/hive.dart';

part 'item_model.g.dart';

@HiveType(typeId: 0)
class ItemModel {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final int price;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String imageUrl;

  @HiveField(4)
  final String category;

  @HiveField(5)
  final bool isAvailable;
  @HiveField(6)
  final String size;
  @HiveField(7)
  final String shopid;

  ItemModel(
      {required this.name,
      required this.price,
      required this.description,
      required this.imageUrl,
      required this.category,
      required this.isAvailable,
      required this.size,
      required this.shopid});
}
