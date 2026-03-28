// lib/screens/detail_screen.dart
import 'package:flutter/material.dart';
import 'app_colors.dart';

class DetailScreen extends StatefulWidget {
  final Map<String, dynamic> product;
  final Function(Map<String, dynamic>) onAddToCart;

  const DetailScreen({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String _selectedSize = 'Medium';
  int _quantity = 1;
  final List<String> _sizes = ['Small', 'Medium', 'Large'];
  final List<int> _sizeExtra = [0, 50, 100]; // Extra price per size

  int get _basePrice => widget.product['price'] as int;
  int get _sizePrice => _sizeExtra[_sizes.indexOf(_selectedSize)];
  int get _totalPrice => (_basePrice + _sizePrice) * _quantity;

  @override
  Widget build(BuildContext context) {
    final gradient = LinearGradient(
      colors: List<Color>.from(widget.product['gradient']),
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      backgroundColor: kCream,
      body: Column(
        children: [
          // ── Hero image ────────────────────
          Container(
            height: 300,
            decoration: BoxDecoration(gradient: gradient),
            child: SafeArea(
              bottom: false,
              child: Stack(
                children: [
                  Center(
                    child: Text(widget.product['emoji'],
                        style: const TextStyle(fontSize: 110)),
                  ),
                  // Back button
                  Positioned(
                    top: 12, left: 20,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: const Icon(Icons.arrow_back_ios_new,
                            size: 16, color: kTextDark),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Details ───────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name & price
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(widget.product['name'],
                            style: kHeading(26)),
                      ),
                      Text(
                        'Rs $_basePrice',
                        style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: kCaramel),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Rating
                  const Row(
                    children: [
                      Text('★★★★★',
                          style: TextStyle(color: kGold, fontSize: 15)),
                      SizedBox(width: 6),
                      Text('4.9 · 320 reviews',
                          style: TextStyle(fontSize: 12, color: kTextGrey)),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Description
                  Text(
                    widget.product['desc'],
                    style: const TextStyle(
                        fontSize: 14, color: kTextGrey, height: 1.6),
                  ),
                  const SizedBox(height: 24),

                  // Size selector
                  Text('Size', style: kHeading(16)),
                  const SizedBox(height: 10),
                  Row(
                    children: List.generate(_sizes.length, (i) {
                      final isActive = _selectedSize == _sizes[i];
                      return Expanded(
                        child: GestureDetector(
                          onTap: () =>
                              setState(() => _selectedSize = _sizes[i]),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: EdgeInsets.only(right: i < 2 ? 10 : 0),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: isActive
                                  ? kCaramel.withOpacity(0.1)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isActive ? kCaramel : kCreamDark,
                                width: 2,
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  _sizes[i][0], // S, M, L
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color:
                                        isActive ? kCaramel : kTextDark,
                                  ),
                                ),
                                Text(
                                  _sizes[i],
                                  style: TextStyle(
                                    fontSize: 11,
                                    color:
                                        isActive ? kCaramel : kTextGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),

                  // Quantity
                  Text('Quantity', style: kHeading(16)),
                  const SizedBox(height: 10),
                  appCard(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (_quantity > 1) {
                              setState(() => _quantity--);
                            }
                          },
                          child: Container(
                            width: 36, height: 36,
                            decoration: BoxDecoration(
                              color: kCreamDark,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.remove,
                                size: 18, color: kBrownMid),
                          ),
                        ),
                        Text(
                          '$_quantity',
                          style: kHeading(20),
                        ),
                        GestureDetector(
                          onTap: () => setState(() => _quantity++),
                          child: Container(
                            width: 36, height: 36,
                            decoration: BoxDecoration(
                              gradient: kButtonGradient,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.add,
                                size: 18, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Add to cart button
                  gradientButton(
                    label: 'Add to Cart  ·  Rs $_totalPrice',
                    onTap: () {
                      widget.onAddToCart({
                        ...widget.product,
                        'size': _selectedSize,
                        'quantity': _quantity,
                        'totalPrice': _totalPrice,
                      });
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
