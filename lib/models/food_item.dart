class FoodItem {
  final int id;
  final String name;
  final String restaurant;
  final double price;
  final double rating;
  final String image;
  final String deliveryTime;
  final String? description;

  FoodItem({
    required this.id,
    required this.name,
    required this.restaurant,
    required this.price,
    required this.rating,
    required this.image,
    required this.deliveryTime,
    this.description,
  });

  FoodItem copyWith({
    int? id,
    String? name,
    String? restaurant,
    double? price,
    double? rating,
    String? image,
    String? deliveryTime,
    String? description,
  }) {
    return FoodItem(
      id: id ?? this.id,
      name: name ?? this.name,
      restaurant: restaurant ?? this.restaurant,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      image: image ?? this.image,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'restaurant': restaurant,
      'price': price,
      'rating': rating,
      'image': image,
      'deliveryTime': deliveryTime,
      'description': description,
    };
  }

  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: json['id'],
      name: json['name'],
      restaurant: json['restaurant'],
      price: json['price'].toDouble(),
      rating: json['rating'].toDouble(),
      image: json['image'],
      deliveryTime: json['deliveryTime'],
      description: json['description'],
    );
  }
}