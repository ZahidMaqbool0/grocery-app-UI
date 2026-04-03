class OrderModel {
  final String? orderId;
  final String? status;
  final String? orderDate;
  final String? deliveryTime;

  // Order Item
  final String? name;
  final int? quantity;
  final double? price;
  final String? image;

  // Payment Model
  final double? subtotal;
  final double? shippingFee;
  final double? discount;
  final double? total;
  final String? paymentMethod;

  // Address Model
  final String? fullAddress;
  final String? city;
  final String? houseNo;

  // Driver Model
  final String? driverName;
  final String? vehicle;
  final String? phone;

  // Tracking Model
  final String? trackingStatus;
  final String? estimatedTime;
  final String? currentLocation;

  OrderModel({
    this.orderId,
    this.status,
    this.orderDate,
    this.deliveryTime,
    this.name,
    this.quantity,
    this.price,
    this.image,
    this.subtotal,
    this.shippingFee,
    this.discount,
    this.total,
    this.paymentMethod,
    this.fullAddress,
    this.city,
    this.houseNo,
    this.driverName,
    this.vehicle,
    this.phone,
    this.trackingStatus,
    this.estimatedTime,
    this.currentLocation,
  });
}
