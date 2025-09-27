import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../models/restaurant.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'food_item_detail_screen.dart';
import 'restaurant_screen.dart';
import 'checkout_screen.dart';
import 'order_tracking_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  String _currentScreen = 'home';
  FoodItem? _selectedItem;
  Restaurant? _selectedRestaurant;
  List<CartItem> _cartItems = [];
  Order? _currentOrder;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      switch (index) {
        case 0:
          _currentScreen = 'home';
          break;
        case 1:
          _currentScreen = 'search';
          break;
        case 2:
          _currentScreen = 'cart';
          break;
        case 3:
          _currentScreen = 'favorites';
          break;
        case 4:
          _currentScreen = 'profile';
          break;
      }
    });
  }

  void _navigateToItemDetail(FoodItem item) {
    setState(() {
      _selectedItem = item;
      _currentScreen = 'item-detail';
    });
  }

  void _navigateToRestaurant(Restaurant restaurant) {
    setState(() {
      _selectedRestaurant = restaurant;
      _currentScreen = 'restaurant';
    });
  }

  void _addToCart(FoodItem item, int quantity, CartOptions? options) {
    setState(() {
      final existingIndex = _cartItems.indexWhere((cartItem) =>
          cartItem.id == item.id &&
          _compareOptions(cartItem.options, options));

      if (existingIndex >= 0) {
        _cartItems[existingIndex] = _cartItems[existingIndex].copyWith(
          quantity: _cartItems[existingIndex].quantity + quantity,
        );
      } else {
        _cartItems.add(CartItem.fromFoodItem(
          item,
          quantity: quantity,
          options: options,
        ));
      }

      _currentScreen = 'home';
      _selectedIndex = 0;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} added to cart!'),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFFFF6B35),
      ),
    );
  }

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

  void _updateCartQuantity(int id, int quantity) {
    setState(() {
      if (quantity == 0) {
        _cartItems.removeWhere((item) => item.id == id);
      } else {
        final index = _cartItems.indexWhere((item) => item.id == id);
        if (index >= 0) {
          _cartItems[index] = _cartItems[index].copyWith(quantity: quantity);
        }
      }
    });
  }

  void _removeFromCart(int id) {
    setState(() {
      _cartItems.removeWhere((item) => item.id == id);
    });
  }

  void _navigateToCheckout() {
    setState(() {
      _currentScreen = 'checkout';
    });
  }

  void _placeOrder(Map<String, dynamic> orderDetails) {
    final order = Order(
      orderId: orderDetails['orderId'],
      status: OrderStatus.confirmed,
      estimatedDelivery: orderDetails['estimatedDelivery'],
      deliveryAddress: orderDetails['deliveryAddress'],
      total: orderDetails['total'],
      restaurant: RestaurantInfo(
        name: _cartItems.isNotEmpty ? _cartItems.first.restaurant : 'Restaurant',
        phone: '+1 (555) 123-4567',
      ),
    );

    setState(() {
      _currentOrder = order;
      _cartItems.clear();
      _currentScreen = 'order-tracking';
    });

    // Simulate order progress
    Future.delayed(const Duration(seconds: 5), () {
      if (_currentOrder != null) {
        setState(() {
          _currentOrder = _currentOrder!.copyWith(status: OrderStatus.preparing);
        });
      }
    });

    Future.delayed(const Duration(seconds: 15), () {
      if (_currentOrder != null) {
        setState(() {
          _currentOrder = _currentOrder!.copyWith(
            status: OrderStatus.onTheWay,
            driver: Driver(
              name: 'Mike Johnson',
              phone: '+1 (555) 987-6543',
              rating: 4.8,
            ),
          );
        });
      }
    });
  }

  void _navigateBack() {
    setState(() {
      _currentScreen = 'home';
      _selectedIndex = 0;
    });
  }

  void _navigateToCart() {
    setState(() {
      _currentScreen = 'cart';
      _selectedIndex = 2;
    });
  }

  void _navigateToSearch() {
    setState(() {
      _currentScreen = 'search';
      _selectedIndex = 1;
    });
  }

  Widget _buildCurrentScreen() {
    switch (_currentScreen) {
      case 'home':
        return HomeScreen(
          onItemClick: _navigateToItemDetail,
          onRestaurantClick: _navigateToRestaurant,
          onSearchTap: _navigateToSearch,
        );
      case 'search':
        return SearchScreen(
          onItemClick: _navigateToItemDetail,
          onRestaurantClick: _navigateToRestaurant,
        );
      case 'cart':
        return CartScreen(
          cartItems: _cartItems,
          onUpdateQuantity: _updateCartQuantity,
          onRemoveItem: _removeFromCart,
          onCheckout: _navigateToCheckout,
        );
      case 'favorites':
        return _buildFavoritesScreen();
      case 'profile':
        return const ProfileScreen();
      case 'item-detail':
        return _selectedItem != null
            ? FoodItemDetailScreen(
                item: _selectedItem!,
                onBack: _navigateBack,
                onAddToCart: _addToCart,
              )
            : Container();
      case 'restaurant':
        return _selectedRestaurant != null
            ? RestaurantScreen(
                restaurant: _selectedRestaurant!,
                onBack: _navigateBack,
                onItemClick: _navigateToItemDetail,
              )
            : Container();
      case 'checkout':
        final total = _calculateTotal();
        return CheckoutScreen(
          onBack: _navigateToCart,
          onPlaceOrder: _placeOrder,
          total: total,
        );
      case 'order-tracking':
        return _currentOrder != null
            ? OrderTrackingScreen(
                order: _currentOrder!,
                onBack: _navigateBack,
              )
            : Container();
      default:
        return Container();
    }
  }

  Widget _buildFavoritesScreen() {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_outline,
              size: 80,
              color: Color(0xFF9CA3AF),
            ),
            SizedBox(height: 16),
            Text(
              'No favorites yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Add some restaurants and dishes to your favorites!',
              style: TextStyle(
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _calculateTotal() {
    double subtotal = _cartItems.fold(0, (sum, item) => sum + item.totalItemPrice);
    return subtotal + 2.99 + 1.99; // delivery fee + service fee
  }

  bool _shouldShowBottomNav() {
    return !['item-detail', 'restaurant', 'checkout', 'order-tracking']
        .contains(_currentScreen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildCurrentScreen(),
      bottomNavigationBar: _shouldShowBottomNav()
          ? BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
              selectedItemColor: const Color(0xFFFF6B35),
              unselectedItemColor: const Color(0xFF9CA3AF),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.search_outlined),
                  activeIcon: Icon(Icons.search),
                  label: 'Search',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.shopping_bag_outlined),
                  activeIcon: Icon(Icons.shopping_bag),
                  label: 'Cart',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite_outline),
                  activeIcon: Icon(Icons.favorite),
                  label: 'Favorites',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  activeIcon: Icon(Icons.person),
                  label: 'Profile',
                ),
              ],
            )
          : null,
    );
  }
}