class CartItemModel {
  final String category;
  final String name;
  final int price;
  final String imageUrl;
  final int quantity;
  final String size;
  final String shopid;
  final String shopname;
  final String shopimage;
  CartItemModel(
      {required this.name,
      required this.price,
      required this.imageUrl,
      required this.quantity,
      required this.category,
      required this.size,
      required this.shopid,
      required this.shopname,
      required this.shopimage});

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
      'quantity': quantity,
      'category': category,
      'size': size,
      'shopid': shopid,
      'shopname': shopname,
      'shopimage': shopimage
    };
  }

  // Convert from Map to CartItemModel
  factory CartItemModel.fromMap(Map<String, dynamic> map) {
    return CartItemModel(
        name: map['name'],
        price: map['price'],
        imageUrl: map['imageUrl'],
        quantity: map['quantity'],
        size: map['size'],
        category: map['category'],
        shopid: map['shopid'],
        shopname: map['shopname'],
        shopimage: map['shopimage']);
  }
}
