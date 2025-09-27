class Restaurant {
  final int id;
  final String name;
  final String cuisine;
  final double rating;
  final String deliveryTime;
  final double deliveryFee;
  final String image;
  final String? description;
  final String? address;

  Restaurant({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.image,
    this.description,
    this.address,
  });

  Restaurant copyWith({
    int? id,
    String? name,
    String? cuisine,
    double? rating,
    String? deliveryTime,
    double? deliveryFee,
    String? image,
    String? description,
    String? address,
  }) {
    return Restaurant(
      id: id ?? this.id,
      name: name ?? this.name,
      cuisine: cuisine ?? this.cuisine,
      rating: rating ?? this.rating,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      image: image ?? this.image,
      description: description ?? this.description,
      address: address ?? this.address,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'cuisine': cuisine,
      'rating': rating,
      'deliveryTime': deliveryTime,
      'deliveryFee': deliveryFee,
      'image': image,
      'description': description,
      'address': address,
    };
  }

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'],
      name: json['name'],
      cuisine: json['cuisine'],
      rating: json['rating'].toDouble(),
      deliveryTime: json['deliveryTime'],
      deliveryFee: json['deliveryFee'].toDouble(),
      image: json['image'],
      description: json['description'],
      address: json['address'],
    );
  }
}