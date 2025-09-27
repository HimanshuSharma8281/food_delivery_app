import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../constants/app_constants.dart';

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;
  final VoidCallback onTap;

  const RestaurantCard({
    super.key,
    required this.restaurant,
    required this.onTap,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImage(),
            _buildContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(AppDimensions.radiusLG),
        topRight: Radius.circular(AppDimensions.radiusLG),
      ),
      child: Image.network(
        restaurant.image,
        width: double.infinity,
        height: 120,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: 120,
            color: AppColors.grey200,
            child: const Icon(
              Icons.restaurant,
              size: AppDimensions.iconXXL,
              color: AppColors.grey400,
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingLG),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildName(),
                    const SizedBox(height: AppDimensions.paddingXS),
                    _buildCuisine(),
                  ],
                ),
              ),
              _buildRating(),
            ],
          ),
          const SizedBox(height: AppDimensions.paddingSM),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildName() {
    return Text(
      restaurant.name,
      style: AppTextStyles.labelMedium.copyWith(
        color: AppColors.textPrimary,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildCuisine() {
    return Text(
      restaurant.cuisine,
      style: AppTextStyles.bodySmall.copyWith(
        color: AppColors.textSecondary,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildRating() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingSM,
        vertical: AppDimensions.paddingXS,
      ),
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.star,
            size: AppDimensions.iconXS,
            color: Colors.amber,
          ),
          const SizedBox(width: 2),
          Text(
            restaurant.rating.toString(),
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(
              Icons.access_time,
              size: AppDimensions.iconXS,
              color: AppColors.textSecondary,
            ),
            const SizedBox(width: AppDimensions.paddingXS),
            Text(
              restaurant.deliveryTime,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        Row(
          children: [
            const Icon(
              Icons.attach_money,
              size: AppDimensions.iconXS,
              color: AppColors.textSecondary,
            ),
            Text(
              '${restaurant.deliveryFee.toStringAsFixed(2)} delivery',
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}