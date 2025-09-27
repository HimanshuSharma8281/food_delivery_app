import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../constants/app_constants.dart';

class FoodItemCard extends StatelessWidget {
  final FoodItem item;
  final VoidCallback onTap;
  final bool isHorizontal;

  const FoodItemCard({
    super.key,
    required this.item,
    required this.onTap,
    this.isHorizontal = true,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
      elevation: AppDimensions.cardElevation,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppDimensions.paddingLG),
          child: isHorizontal ? _buildHorizontalLayout() : _buildVerticalLayout(),
        ),
      ),
    );
  }

  Widget _buildHorizontalLayout() {
    return Row(
      children: [
        _buildImage(size: AppDimensions.avatarXL),
        const SizedBox(width: AppDimensions.paddingLG),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitle(),
              const SizedBox(height: AppDimensions.paddingXS),
              _buildRestaurant(),
              const SizedBox(height: AppDimensions.paddingSM),
              _buildFooter(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildImage(size: double.infinity, height: 120),
        const SizedBox(height: AppDimensions.paddingMD),
        _buildTitle(),
        const SizedBox(height: AppDimensions.paddingXS),
        _buildRestaurant(),
        const SizedBox(height: AppDimensions.paddingSM),
        _buildFooter(),
      ],
    );
  }

  Widget _buildImage({required double size, double? height}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
      child: Image.network(
        item.image,
        width: size == double.infinity ? null : size,
        height: height ?? size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: size == double.infinity ? null : size,
            height: height ?? size,
            color: AppColors.grey200,
            child: const Icon(
              Icons.fastfood,
              color: AppColors.grey400,
            ),
          );
        },
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      item.name,
      style: AppTextStyles.labelMedium.copyWith(
        color: AppColors.textPrimary,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildRestaurant() {
    return Text(
      item.restaurant,
      style: AppTextStyles.bodySmall.copyWith(
        color: AppColors.textSecondary,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '\$${item.price.toStringAsFixed(2)}',
          style: AppTextStyles.labelMedium.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        _buildRatingAndTime(),
      ],
    );
  }

  Widget _buildRatingAndTime() {
    return Row(
      children: [
        Text(
          '⭐ ${item.rating}',
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          ' • ${item.deliveryTime}',
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}