enum OrderStatus { confirmed, preparing, onTheWay, delivered }

class Driver {
  final String name;
  final String phone;
  final double rating;

  Driver({
    required this.name,
    required this.phone,
    required this.rating,
  });

  Driver copyWith({
    String? name,
    String? phone,
    double? rating,
  }) {
    return Driver(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      rating: rating ?? this.rating,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'rating': rating,
    };
  }

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      name: json['name'],
      phone: json['phone'],
      rating: json['rating'].toDouble(),
    );
  }
}

class RestaurantInfo {
  final String name;
  final String phone;

  RestaurantInfo({
    required this.name,
    required this.phone,
  });

  RestaurantInfo copyWith({
    String? name,
    String? phone,
  }) {
    return RestaurantInfo(
      name: name ?? this.name,
      phone: phone ?? this.phone,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
    };
  }

  factory RestaurantInfo.fromJson(Map<String, dynamic> json) {
    return RestaurantInfo(
      name: json['name'],
      phone: json['phone'],
    );
  }
}

class Order {
  final String orderId;
  final OrderStatus status;
  final String estimatedDelivery;
  final String deliveryAddress;
  final double total;
  final RestaurantInfo restaurant;
  final Driver? driver;

  Order({
    required this.orderId,
    required this.status,
    required this.estimatedDelivery,
    required this.deliveryAddress,
    required this.total,
    required this.restaurant,
    this.driver,
  });

  Order copyWith({
    String? orderId,
    OrderStatus? status,
    String? estimatedDelivery,
    String? deliveryAddress,
    double? total,
    RestaurantInfo? restaurant,
    Driver? driver,
  }) {
    return Order(
      orderId: orderId ?? this.orderId,
      status: status ?? this.status,
      estimatedDelivery: estimatedDelivery ?? this.estimatedDelivery,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      total: total ?? this.total,
      restaurant: restaurant ?? this.restaurant,
      driver: driver ?? this.driver,
    );
  }

  String get statusText {
    switch (status) {
      case OrderStatus.confirmed:
        return 'Order Confirmed';
      case OrderStatus.preparing:
        return 'Preparing Your Order';
      case OrderStatus.onTheWay:
        return 'On the Way';
      case OrderStatus.delivered:
        return 'Order Delivered!';
    }
  }

  String get statusMessage {
    switch (status) {
      case OrderStatus.confirmed:
        return 'Your order has been confirmed and will be prepared soon.';
      case OrderStatus.preparing:
        return 'The restaurant is preparing your delicious meal.';
      case OrderStatus.onTheWay:
        return 'Your order is on the way! The driver will arrive soon.';
      case OrderStatus.delivered:
        return 'Your order has been delivered. Enjoy your meal!';
    }
  }

  String get statusEmoji {
    switch (status) {
      case OrderStatus.confirmed:
        return '📋';
      case OrderStatus.preparing:
        return '👨‍🍳';
      case OrderStatus.onTheWay:
        return '🚗';
      case OrderStatus.delivered:
        return '✅';
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'status': status.index,
      'estimatedDelivery': estimatedDelivery,
      'deliveryAddress': deliveryAddress,
      'total': total,
      'restaurant': restaurant.toJson(),
      'driver': driver?.toJson(),
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json['orderId'],
      status: OrderStatus.values[json['status']],
      estimatedDelivery: json['estimatedDelivery'],
      deliveryAddress: json['deliveryAddress'],
      total: json['total'].toDouble(),
      restaurant: RestaurantInfo.fromJson(json['restaurant']),
      driver: json['driver'] != null ? Driver.fromJson(json['driver']) : null,
    );
  }
}