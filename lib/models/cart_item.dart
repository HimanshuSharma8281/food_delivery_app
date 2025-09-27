import 'food_item.dart';

class CartOptions {
  final String? size;
  final List<String>? extras;
  final double? totalPrice;

  CartOptions({
    this.size,
    this.extras,
    this.totalPrice,
  });

  CartOptions copyWith({
    String? size,
    List<String>? extras,
    double? totalPrice,
  }) {
    return CartOptions(
      size: size ?? this.size,
      extras: extras ?? this.extras,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'size': size,
      'extras': extras,
      'totalPrice': totalPrice,
    };
  }

  factory CartOptions.fromJson(Map<String, dynamic> json) {
    return CartOptions(
      size: json['size'],
      extras: json['extras']?.cast<String>(),
      totalPrice: json['totalPrice']?.toDouble(),
    );
  }
}

class CartItem extends FoodItem {
  final int quantity;
  final CartOptions? options;

  CartItem({
    required super.id,
    required super.name,
    required super.restaurant,
    required super.price,
    required super.rating,
    required super.image,
    required super.deliveryTime,
    super.description,
    required this.quantity,
    this.options,
  });

  factory CartItem.fromFoodItem(
    FoodItem foodItem, {
    required int quantity,
    CartOptions? options,
  }) {
    return CartItem(
      id: foodItem.id,
      name: foodItem.name,
      restaurant: foodItem.restaurant,
      price: foodItem.price,
      rating: foodItem.rating,
      image: foodItem.image,
      deliveryTime: foodItem.deliveryTime,
      description: foodItem.description,
      quantity: quantity,
      options: options,
    );
  }

  CartItem copyWith({
    int? id,
    String? name,
    String? restaurant,
    double? price,
    double? rating,
    String? image,
    String? deliveryTime,
    String? description,
    int? quantity,
    CartOptions? options,
  }) {
    return CartItem(
      id: id ?? this.id,
      name: name ?? this.name,
      restaurant: restaurant ?? this.restaurant,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      image: image ?? this.image,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      description: description ?? this.description,
      quantity: quantity ?? this.quantity,
      options: options ?? this.options,
    );
  }

  double get totalItemPrice {
    return (options?.totalPrice ?? price) * quantity;
  }

  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json['quantity'] = quantity;
    json['options'] = options?.toJson();
    return json;
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      name: json['name'],
      restaurant: json['restaurant'],
      price: json['price'].toDouble(),
      rating: json['rating'].toDouble(),
      image: json['image'],
      deliveryTime: json['deliveryTime'],
      description: json['description'],
      quantity: json['quantity'],
      options: json['options'] != null 
          ? CartOptions.fromJson(json['options'])
          : null,
    );
  }
}