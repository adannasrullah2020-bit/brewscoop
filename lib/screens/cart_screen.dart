// lib/screens/cart_screen.dart
import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cart;

  const CartScreen({super.key, required this.cart});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Compute total from all cart items
  int get _total => widget.cart.fold(
      0, (sum, item) => sum + (item['totalPrice'] as int));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kCream,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13),
                        boxShadow: [
                          BoxShadow(
                              color: kBrownDark.withOpacity(0.08),
                              blurRadius: 8)
                        ],
                      ),
                      child: const Icon(Icons.arrow_back_ios_new,
                          size: 16, color: kTextDark),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Text('My Cart 🛒', style: kHeading(22)),
                ],
              ),
            ),

            // ── Cart list or empty state ───────
            Expanded(
              child: widget.cart.isEmpty
                  ? _buildEmpty()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: widget.cart.length,
                      itemBuilder: (_, i) => _buildCartItem(i),
                    ),
            ),

            // ── Bottom summary & checkout ──────
            if (widget.cart.isNotEmpty) _buildCheckoutBar(context),
          ],
        ),
      ),
    );
  }

  // ── Cart Item Row ─────────────────────────
  Widget _buildCartItem(int index) {
    final item = widget.cart[index];
    final gradient = LinearGradient(
      colors: List<Color>.from(item['gradient']),
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: kBrownDark.withOpacity(0.07),
              blurRadius: 10,
              offset: const Offset(0, 3))
        ],
      ),
      child: Row(
        children: [
          // Emoji thumbnail
          Container(
            width: 64, height: 64,
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(item['emoji'],
                  style: const TextStyle(fontSize: 34)),
            ),
          ),
          const SizedBox(width: 12),

          // Name and details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['name'],
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: kTextDark)),
                const SizedBox(height: 3),
                Text('${item['size']} · Qty ${item['quantity']}',
                    style:
                        const TextStyle(fontSize: 12, color: kTextGrey)),
                const SizedBox(height: 4),
                Text(
                  'Rs ${item['totalPrice']}',
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: kCaramel),
                ),
              ],
            ),
          ),

          // Remove button
          GestureDetector(
            onTap: () => setState(() => widget.cart.removeAt(index)),
            child: Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFFFFEEEE),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.delete_outline,
                  color: Color(0xFFE53935), size: 18),
            ),
          ),
        ],
      ),
    );
  }

  // ── Checkout Bar ──────────────────────────
  Widget _buildCheckoutBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
              color: kBrownDark.withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, -4))
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: kTextGrey)),
              Text('Rs $_total',
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: kCaramel)),
            ],
          ),
          const SizedBox(height: 14),
          gradientButton(
            label: 'Proceed to Checkout →',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CheckoutScreen(total: _total),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Empty State ───────────────────────────
  Widget _buildEmpty() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('🛒', style: TextStyle(fontSize: 64)),
          SizedBox(height: 16),
          Text('Your cart is empty',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: kTextDark)),
          SizedBox(height: 6),
          Text('Add items from the menu!',
              style: TextStyle(fontSize: 14, color: kTextGrey)),
        ],
      ),
    );
  }
}
