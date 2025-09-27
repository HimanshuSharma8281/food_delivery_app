import 'package:flutter/material.dart';

// App Colors
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFFFF6B35);
  static const Color primaryLight = Color(0xFFFF8A65);
  static const Color primaryDark = Color(0xFFE64A19);
  
  // Background Colors
  static const Color background = Color(0xFFF9FAFB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color white = Colors.white;
  
  // Text Colors
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textLight = Color(0xFF9CA3AF);
  
  // Grey Scale
  static const Color grey50 = Color(0xFFF9FAFB);
  static const Color grey100 = Color(0xFFF3F4F6);
  static const Color grey200 = Color(0xFFE5E7EB);
  static const Color grey300 = Color(0xFFD1D5DB);
  static const Color grey400 = Color(0xFF9CA3AF);
  static const Color grey500 = Color(0xFF6B7280);
  static const Color grey600 = Color(0xFF4B5563);
  static const Color grey700 = Color(0xFF374151);
  static const Color grey800 = Color(0xFF1F2937);
  static const Color grey900 = Color(0xFF111827);
  
  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);
  
  // Border Colors
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderLight = Color(0xFFF3F4F6);
  
  // Shadow Colors
  static const Color shadow = Color(0x0F000000);
  static const Color shadowLight = Color(0x05000000);
}

// App Text Styles
class AppTextStyles {
  // Headings
  static const TextStyle heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle heading2 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle heading3 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle heading4 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle heading5 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: AppColors.textPrimary,
  );
  
  // Body Text
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: AppColors.textSecondary,
  );
  
  // Labels
  static const TextStyle labelLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle labelMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle labelSmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: AppColors.textPrimary,
  );
  
  // Caption
  static const TextStyle caption = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.3,
    color: AppColors.textSecondary,
  );
}

// App Dimensions
class AppDimensions {
  // Padding & Margins
  static const double paddingXS = 4.0;
  static const double paddingSM = 8.0;
  static const double paddingMD = 12.0;
  static const double paddingLG = 16.0;
  static const double paddingXL = 20.0;
  static const double paddingXXL = 24.0;
  
  // Border Radius
  static const double radiusXS = 4.0;
  static const double radiusSM = 6.0;
  static const double radiusMD = 8.0;
  static const double radiusLG = 12.0;
  static const double radiusXL = 16.0;
  static const double radiusXXL = 20.0;
  
  // Icon Sizes
  static const double iconXS = 12.0;
  static const double iconSM = 16.0;
  static const double iconMD = 20.0;
  static const double iconLG = 24.0;
  static const double iconXL = 32.0;
  static const double iconXXL = 48.0;
  
  // Avatar Sizes
  static const double avatarSM = 32.0;
  static const double avatarMD = 40.0;
  static const double avatarLG = 48.0;
  static const double avatarXL = 64.0;
  static const double avatarXXL = 80.0;
  
  // Button Heights
  static const double buttonHeightSM = 32.0;
  static const double buttonHeightMD = 40.0;
  static const double buttonHeightLG = 48.0;
  static const double buttonHeightXL = 56.0;
  
  // App Bar
  static const double appBarHeight = 56.0;
  static const double bottomNavHeight = 80.0;
  
  // Card
  static const double cardElevation = 2.0;
  static const double cardRadius = 12.0;
  
  // Input
  static const double inputHeight = 48.0;
  static const double inputRadius = 8.0;
}

// App Durations
class AppDurations {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration snackBar = Duration(seconds: 3);
  static const Duration toast = Duration(seconds: 2);
}

// App Strings
class AppStrings {
  // App Info
  static const String appName = 'Food Delivery';
  static const String appVersion = '1.0.0';
  
  // Navigation
  static const String home = 'Home';
  static const String searchTab = 'Search';
  static const String cart = 'Cart';
  static const String favorites = 'Favorites';
  static const String profile = 'Profile';
  
  // Common Actions
  static const String cancel = 'Cancel';
  static const String confirm = 'Confirm';
  static const String ok = 'OK';
  static const String yes = 'Yes';
  static const String no = 'No';
  static const String save = 'Save';
  static const String edit = 'Edit';
  static const String delete = 'Delete';
  static const String remove = 'Remove';
  static const String add = 'Add';
  static const String update = 'Update';
  static const String loading = 'Loading...';
  static const String retry = 'Retry';
  
  // Food & Restaurant
  static const String addToCart = 'Add to Cart';
  static const String viewMenu = 'View Menu';
  static const String orderNow = 'Order Now';
  static const String checkout = 'Checkout';
  static const String placeOrder = 'Place Order';
  static const String trackOrder = 'Track Order';
  
  // Cart
  static const String emptyCart = 'Your cart is empty';
  static const String emptyCartMessage = 'Add some delicious food to get started!';
  static const String subtotal = 'Subtotal';
  static const String deliveryFee = 'Delivery Fee';
  static const String serviceFee = 'Service Fee';
  static const String total = 'Total';
  
  // Search
  static const String searchFood = 'Search for food...';
  static const String recentSearches = 'Recent Searches';
  static const String popularSearches = 'Popular Searches';
  static const String noResults = 'No results found';
  
  // Profile
  static const String editProfile = 'Edit Profile';
  static const String orderHistory = 'Order History';
  static const String addressBook = 'Address Book';
  static const String paymentMethods = 'Payment Methods';
  static const String notifications = 'Notifications';
  static const String settings = 'Settings';
  static const String helpSupport = 'Help & Support';
  static const String logout = 'Logout';
  
  // Order Status
  static const String orderConfirmed = 'Order Confirmed';
  static const String preparing = 'Preparing';
  static const String onTheWay = 'On the Way';
  static const String delivered = 'Delivered';
  
  // Error Messages
  static const String networkError = 'Network connection error';
  static const String serverError = 'Server error occurred';
  static const String unknownError = 'An unknown error occurred';
  static const String invalidInput = 'Please check your input';
  
  // Success Messages
  static const String orderPlaced = 'Order placed successfully!';
  static const String addedToCart = 'Added to cart';
  static const String removedFromCart = 'Removed from cart';
  static const String profileUpdated = 'Profile updated successfully';
}

// App Assets (if you plan to add local images)
class AppAssets {
  static const String _images = 'assets/images/';
  static const String _icons = 'assets/icons/';
  
  // Placeholder images
  static const String placeholderFood = '${_images}placeholder_food.png';
  static const String placeholderRestaurant = '${_images}placeholder_restaurant.png';
  static const String placeholderUser = '${_images}placeholder_user.png';
  
  // App icons
  static const String appIcon = '${_icons}app_icon.png';
  static const String appLogo = '${_icons}app_logo.png';
}

// App Configuration
class AppConfig {
  // API Configuration (if you plan to add backend)
  static const String baseUrl = 'https://api.fooddelivery.com';
  static const String apiVersion = 'v1';
  
  // App Configuration
  static const int maxCartItems = 50;
  static const double maxDeliveryDistance = 20.0; // km
  static const double minOrderAmount = 10.0;
  
  // Animation Configuration
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Curve defaultAnimationCurve = Curves.easeInOut;
}
