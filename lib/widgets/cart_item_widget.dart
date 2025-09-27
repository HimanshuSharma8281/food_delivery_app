import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../constants/app_constants.dart';

class CartItemWidget extends StatelessWidget {
  final CartItem item;
  final Function(int) onQuantityChanged;
  final VoidCallback onRemove;

  const CartItemWidget({
    super.key,
    required this.item,
    required this.onQuantityChanged,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingLG),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImage(),
          const SizedBox(width: AppDimensions.paddingMD),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: AppDimensions.paddingXS),
                _buildRestaurant(),
                if (item.options != null) ...[
                  const SizedBox(height: AppDimensions.paddingXS),
                  _buildOptions(),
                ],
                const SizedBox(height: AppDimensions.paddingSM),
                _buildFooter(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
      child: Image.network(
        item.image,
        width: AppDimensions.avatarXL,
        height: AppDimensions.avatarXL,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: AppDimensions.avatarXL,
            height: AppDimensions.avatarXL,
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

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Text(
            item.name,
            style: AppTextStyles.labelMedium.copyWith(
              color: AppColors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        GestureDetector(
          onTap: onRemove,
          child: Container(
            padding: const EdgeInsets.all(AppDimensions.paddingXS),
            child: const Icon(
              Icons.close,
              size: AppDimensions.iconSM,
              color: AppColors.textLight,
            ),
          ),
        ),
      ],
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

  Widget _buildOptions() {
    final options = item.options!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (options.size != null)
          Text(
            'Size: ${options.size}',
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textLight,
            ),
          ),
        if (options.extras != null && options.extras!.isNotEmpty)
          Text(
            'Extras: ${options.extras!.join(', ')}',
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textLight,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
      ],
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '\$${item.totalItemPrice.toStringAsFixed(2)}',
          style: AppTextStyles.labelMedium.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        _buildQuantitySelector(),
      ],
    );
  }

  Widget _buildQuantitySelector() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildQuantityButton(
            icon: Icons.remove,
            onTap: () {
              if (item.quantity > 1) {
                onQuantityChanged(item.quantity - 1);
              } else {
                onRemove();
              }
            },
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingMD,
            ),
            child: Text(
              '${item.quantity}',
              style: AppTextStyles.labelMedium.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
          _buildQuantityButton(
            icon: Icons.add,
            onTap: () => onQuantityChanged(item.quantity + 1),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: AppDimensions.buttonHeightSM,
        height: AppDimensions.buttonHeightSM,
        decoration: const BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: AppDimensions.iconSM,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}