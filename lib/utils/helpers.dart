import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class Helpers {
  // Format price with currency
  static String formatPrice(double price) {
    return '\$${price.toStringAsFixed(2)}';
  }

  // Format rating with star
  static String formatRating(double rating) {
    return '⭐ ${rating.toString()}';
  }

  // Generate order ID
  static String generateOrderId() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = DateTime.now().millisecondsSinceEpoch;
    return List.generate(8, (index) => 
      chars[(random + index) % chars.length]).join();
  }

  // Format delivery time
  static String formatDeliveryTime(String time) {
    return time;
  }

  // Get time greeting
  static String getTimeGreeting() {
    final hour = DateTime.now().hour;
    
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  // Show snack bar with app styling
  static void showSnackBar(BuildContext context, String message, {
    bool isError = false,
    Duration duration = AppDurations.snackBar,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.white,
          ),
        ),
        backgroundColor: isError ? AppColors.error : AppColors.primary,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
        ),
        margin: const EdgeInsets.all(AppDimensions.paddingLG),
      ),
    );
  }

  // Show loading dialog
  static void showLoadingDialog(BuildContext context, {String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
            const SizedBox(height: AppDimensions.paddingLG),
            Text(
              message ?? AppStrings.loading,
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
        ),
      ),
    );
  }

  // Hide loading dialog
  static void hideLoadingDialog(BuildContext context) {
    Navigator.of(context).pop();
  }

  // Show confirmation dialog
  static Future<bool?> showConfirmationDialog(
    BuildContext context, {
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          title,
          style: AppTextStyles.heading4,
        ),
        content: Text(
          message,
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              cancelText ?? AppStrings.cancel,
              style: AppTextStyles.labelMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              confirmText ?? AppStrings.confirm,
              style: AppTextStyles.labelMedium.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
        ),
      ),
    );
  }

  // Validate email
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // Validate phone number
  static bool isValidPhone(String phone) {
    return RegExp(r'^\+?[\d\s\-\(\)]{10,}$').hasMatch(phone);
  }

  // Format phone number for display
  static String formatPhone(String phone) {
    if (phone.length >= 10) {
      return '${phone.substring(0, 3)}-${phone.substring(3, 6)}-${phone.substring(6)}';
    }
    return phone;
  }

  // Calculate estimated delivery time
  static String calculateDeliveryTime(int baseMinutes, {int variation = 5}) {
    final min = baseMinutes - variation;
    final max = baseMinutes + variation;
    return '$min-$max min';
  }

  // Get status color
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return AppColors.info;
      case 'preparing':
        return AppColors.warning;
      case 'on_the_way':
      case 'ontheway':
        return AppColors.primary;
      case 'delivered':
        return AppColors.success;
      default:
        return AppColors.textSecondary;
    }
  }

  // Format address for display
  static String formatAddress(String address) {
    // Truncate long addresses
    if (address.length > 50) {
      return '${address.substring(0, 47)}...';
    }
    return address;
  }

  // Get cuisine emoji
  static String getCuisineEmoji(String cuisine) {
    switch (cuisine.toLowerCase()) {
      case 'italian':
        return '🍝';
      case 'chinese':
        return '🥡';
      case 'japanese':
        return '🍣';
      case 'american':
        return '🍔';
      case 'mexican':
        return '🌮';
      case 'indian':
        return '🍛';
      case 'thai':
        return '🍜';
      case 'mediterranean':
        return '🥙';
      case 'healthy':
        return '🥗';
      default:
        return '🍽️';
    }
  }

  // Debounce function for search
  static Timer? _debounceTimer;
  static void debounce(VoidCallback callback, {Duration delay = const Duration(milliseconds: 500)}) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(delay, callback);
  }
}

// Timer class for debounce
class Timer {
  Timer(Duration duration, VoidCallback callback) {
    Future.delayed(duration, callback);
  }
  
  void cancel() {
    // Implementation would depend on the actual timer used
  }
}