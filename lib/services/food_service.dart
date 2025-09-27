import '../models/food_item.dart';
import '../models/restaurant.dart';

class FoodService {
  static const String _unsplashBase = 'https://images.unsplash.com';

  // Mock food items data
  static List<FoodItem> getFeaturedItems() {
    return [
      FoodItem(
        id: 1,
        name: "Margherita Pizza",
        restaurant: "Pizza Palace",
        price: 12.99,
        rating: 4.8,
        image: "$_unsplashBase/photo-1663858835211-3883764dcd52?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
        deliveryTime: "25-30 min",
        description: "Fresh mozzarella, tomato sauce, and basil on crispy thin crust",
      ),
      FoodItem(
        id: 2,
        name: "Classic Burger",
        restaurant: "Burger House",
        price: 9.99,
        rating: 4.6,
        image: "$_unsplashBase/photo-1656439659132-24c68e36b553?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
        deliveryTime: "15-20 min",
        description: "Juicy beef patty with lettuce, tomato, onion, and special sauce",
      ),
      FoodItem(
        id: 3,
        name: "Chicken Caesar Salad",
        restaurant: "Fresh Garden",
        price: 11.50,
        rating: 4.7,
        image: "$_unsplashBase/photo-1651352650142-385087834d9d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
        deliveryTime: "10-15 min",
        description: "Grilled chicken breast over crisp romaine with caesar dressing",
      ),
    ];
  }

  static List<Restaurant> getPopularRestaurants() {
    return [
      Restaurant(
        id: 1,
        name: "Pizza Palace",
        cuisine: "Italian",
        rating: 4.8,
        deliveryTime: "25-30 min",
        deliveryFee: 2.99,
        image: "$_unsplashBase/photo-1663858835211-3883764dcd52?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
        description: "Authentic Italian pizza made with traditional recipes",
        address: "123 Main Street, Downtown",
      ),
      Restaurant(
        id: 2,
        name: "Pasta Corner",
        cuisine: "Italian",
        rating: 4.7,
        deliveryTime: "20-25 min",
        deliveryFee: 1.99,
        image: "$_unsplashBase/photo-1749169337822-d875fd6f4c9d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
        description: "Fresh homemade pasta with authentic Italian flavors",
        address: "456 Oak Avenue, Little Italy",
      ),
      Restaurant(
        id: 3,
        name: "Sushi Bar",
        cuisine: "Japanese",
        rating: 4.9,
        deliveryTime: "30-35 min",
        deliveryFee: 3.99,
        image: "$_unsplashBase/photo-1700324822763-956100f79b0d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
        description: "Fresh sushi and sashimi prepared by master chefs",
        address: "789 Sakura Street, Japan Town",
      ),
      Restaurant(
        id: 4,
        name: "Burger House",
        cuisine: "American",
        rating: 4.6,
        deliveryTime: "15-20 min",
        deliveryFee: 2.49,
        image: "$_unsplashBase/photo-1656439659132-24c68e36b553?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
        description: "Gourmet burgers made with premium ingredients",
        address: "321 Burger Lane, Food District",
      ),
      Restaurant(
        id: 5,
        name: "Fresh Garden",
        cuisine: "Healthy",
        rating: 4.5,
        deliveryTime: "10-15 min",
        deliveryFee: 1.99,
        image: "$_unsplashBase/photo-1651352650142-385087834d9d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
        description: "Fresh salads, smoothies, and healthy meal options",
        address: "654 Health Street, Green District",
      ),
    ];
  }

  static List<String> getFoodCategories() {
    return [
      "🍕 Pizza",
      "🍔 Burgers", 
      "🍝 Pasta",
      "🍣 Sushi",
      "🥗 Salads",
      "🍰 Desserts",
      "🍜 Asian",
      "🌮 Mexican",
      "🍛 Indian",
      "🥙 Mediterranean"
    ];
  }

  static List<FoodItem> searchFood(String query) {
    final allItems = [
      ...getFeaturedItems(),
      FoodItem(
        id: 4,
        name: "Pepperoni Pizza",
        restaurant: "Pizza Palace",
        price: 14.99,
        rating: 4.7,
        image: "$_unsplashBase/photo-1663858835211-3883764dcd52?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
        deliveryTime: "25-30 min",
        description: "Classic pepperoni pizza with mozzarella cheese",
      ),
      FoodItem(
        id: 5,
        name: "Pasta Carbonara",
        restaurant: "Pasta Corner", 
        price: 13.99,
        rating: 4.6,
        image: "$_unsplashBase/photo-1749169337822-d875fd6f4c9d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
        deliveryTime: "20-25 min",
        description: "Creamy pasta with bacon, eggs, and parmesan cheese",
      ),
      FoodItem(
        id: 6,
        name: "California Roll",
        restaurant: "Sushi Bar",
        price: 8.99,
        rating: 4.8,
        image: "$_unsplashBase/photo-1700324822763-956100f79b0d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
        deliveryTime: "30-35 min",
        description: "Fresh sushi roll with crab, avocado, and cucumber",
      ),
    ];

    if (query.isEmpty) return allItems;

    return allItems.where((item) {
      return item.name.toLowerCase().contains(query.toLowerCase()) ||
             item.restaurant.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  static List<String> getRecentSearches() {
    return ['Pizza', 'Burger', 'Sushi', 'Italian'];
  }

  static List<String> getPopularSearches() {
    return [
      'Pizza',
      'Chinese Food', 
      'Burgers',
      'Thai Food',
      'Mexican',
      'Indian',
      'Sushi',
      'Pasta',
      'Salads',
      'Desserts'
    ];
  }

  // Get restaurant menu items
  static List<FoodItem> getRestaurantMenu(int restaurantId) {
    switch (restaurantId) {
      case 1: // Pizza Palace
        return [
          FoodItem(
            id: 1,
            name: "Margherita Pizza",
            restaurant: "Pizza Palace",
            price: 12.99,
            rating: 4.8,
            image: "$_unsplashBase/photo-1663858835211-3883764dcd52?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
            deliveryTime: "25-30 min",
            description: "Fresh mozzarella, tomato sauce, and basil",
          ),
          FoodItem(
            id: 4,
            name: "Pepperoni Pizza",
            restaurant: "Pizza Palace",
            price: 14.99,
            rating: 4.7,
            image: "$_unsplashBase/photo-1663858835211-3883764dcd52?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
            deliveryTime: "25-30 min",
            description: "Classic pepperoni with mozzarella cheese",
          ),
        ];
      case 2: // Pasta Corner
        return [
          FoodItem(
            id: 5,
            name: "Pasta Carbonara",
            restaurant: "Pasta Corner",
            price: 13.99,
            rating: 4.6,
            image: "$_unsplashBase/photo-1749169337822-d875fd6f4c9d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
            deliveryTime: "20-25 min",
            description: "Creamy pasta with bacon and parmesan",
          ),
        ];
      case 3: // Sushi Bar
        return [
          FoodItem(
            id: 6,
            name: "California Roll",
            restaurant: "Sushi Bar",
            price: 8.99,
            rating: 4.8,
            image: "$_unsplashBase/photo-1700324822763-956100f79b0d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080",
            deliveryTime: "30-35 min",
            description: "Crab, avocado, and cucumber roll",
          ),
        ];
      default:
        return [];
    }
  }
}