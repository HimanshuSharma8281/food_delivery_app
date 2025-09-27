import '../models/cart_item.dart';
import '../models/food_item.dart';

class CartService {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => List.unmodifiable(_cartItems);

  int get itemCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _cartItems.fold(0.0, (sum, item) => sum + item.totalItemPrice);

  double get deliveryFee => 2.99;
  double get serviceFee => 1.99;
  double get total => subtotal + deliveryFee + serviceFee;

  bool get isEmpty => _cartItems.isEmpty;
  bool get isNotEmpty => _cartItems.isNotEmpty;

  void addItem(FoodItem foodItem, int quantity, [CartOptions? options]) {
    final existingIndex = _cartItems.indexWhere((cartItem) =>
        cartItem.id == foodItem.id &&
        _compareOptions(cartItem.options, options));

    if (existingIndex >= 0) {
      // Update existing item quantity
      _cartItems[existingIndex] = _cartItems[existingIndex].copyWith(
        quantity: _cartItems[existingIndex].quantity + quantity,
      );
    } else {
      // Add new item
      _cartItems.add(CartItem.fromFoodItem(
        foodItem,
        quantity: quantity,
        options: options,
      ));
    }
  }

  void updateItemQuantity(int itemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(itemId);
      return;
    }

    final index = _cartItems.indexWhere((item) => item.id == itemId);
    if (index >= 0) {
      _cartItems[index] = _cartItems[index].copyWith(quantity: newQuantity);
    }
  }

  void removeItem(int itemId) {
    _cartItems.removeWhere((item) => item.id == itemId);
  }

  void clearCart() {
    _cartItems.clear();
  }

  CartItem? getItem(int itemId) {
    try {
      return _cartItems.firstWhere((item) => item.id == itemId);
    } catch (e) {
      return null;
    }
  }

  bool hasItem(int itemId) {
    return _cartItems.any((item) => item.id == itemId);
  }

  int getItemQuantity(int itemId) {
    final item = getItem(itemId);
    return item?.quantity ?? 0;
  }

  // Helper method to compare cart options
  bool _compareOptions(CartOptions? options1, CartOptions? options2) {
    if (options1 == null && options2 == null) return true;
    if (options1 == null || options2 == null) return false;
    
    return options1.size == options2.size &&
           _listsEqual(options1.extras, options2.extras);
  }

  bool _listsEqual(List<String>? list1, List<String>? list2) {
    if (list1 == null && list2 == null) return true;
    if (list1 == null || list2 == null) return false;
    if (list1.length != list2.length) return false;
    
    for (int i = 0; i < list1.length; i++) {
      if (!list2.contains(list1[i])) return false;
    }
    return true;
  }

  // Get cart summary for checkout
  Map<String, dynamic> getCartSummary() {
    return {
      'items': _cartItems.length,
      'totalQuantity': itemCount,
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'serviceFee': serviceFee,
      'total': total,
    };
  }

  // Get items grouped by restaurant
  Map<String, List<CartItem>> getItemsByRestaurant() {
    final Map<String, List<CartItem>> grouped = {};
    
    for (final item in _cartItems) {
      if (grouped.containsKey(item.restaurant)) {
        grouped[item.restaurant]!.add(item);
      } else {
        grouped[item.restaurant] = [item];
      }
    }
    
    return grouped;
  }

  // Check if cart has items from multiple restaurants
  bool hasMultipleRestaurants() {
    if (_cartItems.isEmpty) return false;
    
    final firstRestaurant = _cartItems.first.restaurant;
    return _cartItems.any((item) => item.restaurant != firstRestaurant);
  }

  // Get the primary restaurant (most items)
  String? getPrimaryRestaurant() {
    if (_cartItems.isEmpty) return null;
    
    final restaurantCounts = <String, int>{};
    for (final item in _cartItems) {
      restaurantCounts[item.restaurant] = 
          (restaurantCounts[item.restaurant] ?? 0) + item.quantity;
    }
    
    return restaurantCounts.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
  }
}