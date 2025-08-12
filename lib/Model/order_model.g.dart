// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OrderModelAdapter extends TypeAdapter<OrderModel> {
  @override
  final int typeId = 3;

  @override
  OrderModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OrderModel(
      userName: fields[0] as String,
      userPhone: fields[1] as String,
      shopName: fields[2] as String,
      shopPhone: fields[3] as String,
      shopImage: fields[4] as String,
      userLocation: fields[5] as String,
      orderedAt: fields[6] as String,
      orderId: fields[7] as String,
      userId: fields[8] as String,
      shopId: fields[9] as String,
      items: (fields[10] as List).cast<dynamic>(),
      total: fields[11] as double,
      note: fields[12] as String,
      deliveryId: fields[13] as String?,
      timestamps: fields[14] as OrderTimestamps,
      status: fields[15] as String,
      shopStatus: fields[16] as String,
      deliveryStatus: fields[17] as String,
    );
  }

  @override
  void write(BinaryWriter writer, OrderModel obj) {
    writer
      ..writeByte(18)
      ..writeByte(0)
      ..write(obj.userName)
      ..writeByte(1)
      ..write(obj.userPhone)
      ..writeByte(2)
      ..write(obj.shopName)
      ..writeByte(3)
      ..write(obj.shopPhone)
      ..writeByte(4)
      ..write(obj.shopImage)
      ..writeByte(5)
      ..write(obj.userLocation)
      ..writeByte(6)
      ..write(obj.orderedAt)
      ..writeByte(7)
      ..write(obj.orderId)
      ..writeByte(8)
      ..write(obj.userId)
      ..writeByte(9)
      ..write(obj.shopId)
      ..writeByte(10)
      ..write(obj.items)
      ..writeByte(11)
      ..write(obj.total)
      ..writeByte(12)
      ..write(obj.note)
      ..writeByte(13)
      ..write(obj.deliveryId)
      ..writeByte(14)
      ..write(obj.timestamps)
      ..writeByte(15)
      ..write(obj.status)
      ..writeByte(16)
      ..write(obj.shopStatus)
      ..writeByte(17)
      ..write(obj.deliveryStatus);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OrderModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OrderTimestampsAdapter extends TypeAdapter<OrderTimestamps> {
  @override
  final int typeId = 4;

  @override
  OrderTimestamps read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OrderTimestamps(
      orderedAt: fields[0] as String,
      preparing: fields[1] as String?,
      pickedAt: fields[2] as String?,
      deliveredAt: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, OrderTimestamps obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.orderedAt)
      ..writeByte(1)
      ..write(obj.preparing)
      ..writeByte(2)
      ..write(obj.pickedAt)
      ..writeByte(3)
      ..write(obj.deliveredAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OrderTimestampsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
