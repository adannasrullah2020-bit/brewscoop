// lib/screens/checkout_screen.dart
import 'package:flutter/material.dart';
import 'app_colors.dart';

class CheckoutScreen extends StatefulWidget {
  final int total;

  const CheckoutScreen({super.key, required this.total});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _deliveryType  = 'Delivery';
  int _paymentIndex     = 0;
  bool _isLoading       = false;

  final List<Map<String, String>> _payments = [
    {'icon': '💵', 'label': 'Cash on Delivery'},
    {'icon': '📱', 'label': 'EasyPaisa'},
    {'icon': '💳', 'label': 'JazzCash'},
  ];

  void _placeOrder() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isLoading = false);
    _showSuccessDialog();
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            // Success icon
            Container(
              width: 80, height: 80,
              decoration: const BoxDecoration(
                color: Color(0xFF4CAF50),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 44),
            ),
            const SizedBox(height: 16),
            Text('Order Placed!', style: kHeading(22)),
            const SizedBox(height: 8),
            const Text(
              'Your order is confirmed\nand being prepared ☕',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: kTextGrey, height: 1.5),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: kCreamDark,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Order #BS-2847',
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: kCaramel),
              ),
            ),
            const SizedBox(height: 20),
            gradientButton(
              label: 'Back to Home',
              onTap: () {
                // Pop dialog, checkout, cart → back to Home
                Navigator.of(context)
                  ..pop()
                  ..pop()
                  ..pop()
                  ..pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kCream,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ─────────────────────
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
                  Text('Checkout', style: kHeading(22)),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Delivery type ────────
                    Text('Delivery Type', style: kHeading(16)),
                    const SizedBox(height: 12),
                    Row(
                      children: ['Delivery', 'Pickup'].map((type) {
                        final isActive = _deliveryType == type;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _deliveryType = type),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: EdgeInsets.only(
                                  right: type == 'Delivery' ? 12 : 0),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 16),
                              decoration: BoxDecoration(
                                color: isActive
                                    ? kCaramel.withOpacity(0.08)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color:
                                      isActive ? kCaramel : kCreamDark,
                                  width: 2,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    type == 'Delivery' ? '🏍️' : '🏪',
                                    style: const TextStyle(fontSize: 26),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    type,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: isActive
                                          ? kCaramel
                                          : kTextGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),

                    // ── Address ──────────────
                    if (_deliveryType == 'Delivery') ...[
                      Text('Delivery Address', style: kHeading(16)),
                      const SizedBox(height: 12),
                      appCard(
                        child: Row(
                          children: [
                            const Text('📍',
                                style: TextStyle(fontSize: 22)),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text('House 12, Street 4, F-7/2',
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: kTextDark)),
                                  SizedBox(height: 2),
                                  Text('Islamabad, Pakistan',
                                      style: TextStyle(
                                          fontSize: 13,
                                          color: kTextGrey)),
                                ],
                              ),
                            ),
                            const Text('Change',
                                style: TextStyle(
                                    fontSize: 13,
                                    color: kCaramel,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // ── Payment ──────────────
                    Text('Payment Method', style: kHeading(16)),
                    const SizedBox(height: 12),
                    ...List.generate(_payments.length, (i) {
                      final isActive = _paymentIndex == i;
                      return GestureDetector(
                        onTap: () => setState(() => _paymentIndex = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isActive ? kCaramel : kCreamDark,
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Text(_payments[i]['icon']!,
                                  style: const TextStyle(fontSize: 22)),
                              const SizedBox(width: 12),
                              Text(_payments[i]['label']!,
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: kTextDark)),
                              const Spacer(),
                              // Radio dot
                              Container(
                                width: 20, height: 20,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isActive
                                        ? kCaramel
                                        : kCreamDark,
                                    width: 2,
                                  ),
                                ),
                                child: isActive
                                    ? Center(
                                        child: Container(
                                          width: 10, height: 10,
                                          decoration: const BoxDecoration(
                                            color: kCaramel,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                      )
                                    : null,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 24),

                    // ── Order total ──────────
                    appCard(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total to Pay',
                              style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: kTextGrey)),
                          Text('Rs ${widget.total + 50}',
                              style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: kCaramel)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ── Place order button ───
                    _isLoading
                        ? const Center(
                            child: CircularProgressIndicator(
                                color: kCaramel))
                        : gradientButton(
                            label: 'Place Order 🎉',
                            onTap: _placeOrder,
                          ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
