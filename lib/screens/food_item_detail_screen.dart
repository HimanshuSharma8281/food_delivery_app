import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../models/cart_item.dart';

class SizeOption {
  final String name;
  final double price;

  SizeOption({required this.name, required this.price});
}

class ExtraOption {
  final String name;
  final double price;

  ExtraOption({required this.name, required this.price});
}

class FoodItemDetailScreen extends StatefulWidget {
  final FoodItem item;
  final VoidCallback onBack;
  final Function(FoodItem, int, CartOptions?) onAddToCart;

  const FoodItemDetailScreen({
    super.key,
    required this.item,
    required this.onBack,
    required this.onAddToCart,
  });

  @override
  State<FoodItemDetailScreen> createState() => _FoodItemDetailScreenState();
}

class _FoodItemDetailScreenState extends State<FoodItemDetailScreen> {
  int _quantity = 1;
  String _selectedSize = 'Medium';
  List<String> _selectedExtras = [];

  final List<SizeOption> _sizes = [
    SizeOption(name: 'Small', price: 0),
    SizeOption(name: 'Medium', price: 2),
    SizeOption(name: 'Large', price: 4),
  ];

  final List<ExtraOption> _extras = [
    ExtraOption(name: 'Extra Cheese', price: 1.5),
    ExtraOption(name: 'Mushrooms', price: 1),
    ExtraOption(name: 'Pepperoni', price: 2),
    ExtraOption(name: 'Extra Sauce', price: 0.5),
  ];

  double _calculateTotalPrice() {
    double total = widget.item.price;
    final sizePrice = _sizes.firstWhere((s) => s.name == _selectedSize).price;
    total += sizePrice;

    for (String extraName in _selectedExtras) {
      final extra = _extras.firstWhere((e) => e.name == extraName);
      total += extra.price;
    }

    return total * _quantity;
  }

  void _handleAddToCart() {
    final options = CartOptions(
      size: _selectedSize,
      extras: List.from(_selectedExtras),
      totalPrice: _calculateTotalPrice() / _quantity,
    );

    widget.onAddToCart(widget.item, _quantity, options);
  }

  void _toggleExtra(String extraName) {
    setState(() {
      if (_selectedExtras.contains(extraName)) {
        _selectedExtras.remove(extraName);
      } else {
        _selectedExtras.add(extraName);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header with Image
          Stack(
            children: [
              SizedBox(
                height: 300,
                width: double.infinity,
                child: Image.network(
                  widget.item.image,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.fastfood,
                        size: 80,
                      ),
                    );
                  },
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: widget.onBack,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_back),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Item Info
                    Text(
                      widget.item.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.item.restaurant,
                      style: const TextStyle(
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          '\$${widget.item.price.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18,
                            color: Color(0xFFFF6B35),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '⭐ ${widget.item.rating}',
                          style: const TextStyle(
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        Text(
                          ' • ${widget.item.deliveryTime}',
                          style: const TextStyle(
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.item.description ??
                          "Delicious and freshly prepared with the finest ingredients. Perfect for sharing or enjoying on your own.",
                      style: const TextStyle(
                        color: Color(0xFF6B7280),
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Size Selection
                    const Text(
                      'Size',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Column(
                      children: _sizes.map((size) {
                        final isSelected = _selectedSize == size.name;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedSize = size.name;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFFFF6B35)
                                    : const Color(0xFFE5E7EB),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(8),
                              color: isSelected
                                  ? const Color(0xFFFF6B35).withOpacity(0.1)
                                  : null,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(size.name),
                                Text(
                                  size.price > 0
                                      ? '+\$${size.price.toStringAsFixed(2)}'
                                      : 'Free',
                                  style: const TextStyle(
                                    color: Color(0xFFFF6B35),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 24),

                    // Extras
                    const Text(
                      'Add Extras',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Column(
                      children: _extras.map((extra) {
                        final isSelected = _selectedExtras.contains(extra.name);
                        return GestureDetector(
                          onTap: () => _toggleExtra(extra.name),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFFFF6B35)
                                    : const Color(0xFFE5E7EB),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(8),
                              color: isSelected
                                  ? const Color(0xFFFF6B35).withOpacity(0.1)
                                  : null,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(extra.name),
                                Text(
                                  '+\$${extra.price.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    color: Color(0xFFFF6B35),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 24),

                    // Quantity
                    const Text(
                      'Quantity',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (_quantity > 1) {
                              setState(() {
                                _quantity--;
                              });
                            }
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(Icons.remove),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '$_quantity',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 16),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _quantity++;
                            });
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(Icons.add),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),

          // Add to Cart Button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Color(0xFFF3F4F6)),
              ),
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _handleAddToCart,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B35),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.shopping_bag),
                    const SizedBox(width: 8),
                    Text(
                      'Add to Cart - \$${_calculateTotalPrice().toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}