// lib/screens/app_colors.dart
// All colors, styles, and reusable helpers in one place

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ── Colors ──────────────────────────────────
const kBrownDark   = Color(0xFF2C1810);
const kBrownMid    = Color(0xFF6B3A2A);
const kCaramel     = Color(0xFFC8854A);
const kGold        = Color(0xFFE8A838);
const kCream       = Color(0xFFFDF6EC);
const kCreamDark   = Color(0xFFF0DCC0);
const kTextDark    = Color(0xFF1A0F0A);
const kTextGrey    = Color(0xFF9B7B6B);

// ── Gradients ───────────────────────────────
const kHeroGradient = LinearGradient(
  colors: [kBrownDark, kBrownMid],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const kButtonGradient = LinearGradient(
  colors: [kBrownMid, kCaramel],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

// ── Text Styles ─────────────────────────────
TextStyle kHeading(double size) => GoogleFonts.playfairDisplay(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: kTextDark,
    );

TextStyle kHeadingWhite(double size) => GoogleFonts.playfairDisplay(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: kCream,
    );

// ── Reusable gradient button ─────────────────
Widget gradientButton({
  required String label,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      height: 52,
      decoration: BoxDecoration(
        gradient: kButtonGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: kCaramel.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    ),
  );
}

// ── Reusable card container ──────────────────
Widget appCard({required Widget child, EdgeInsets? padding}) {
  return Container(
    padding: padding ?? const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: kBrownDark.withOpacity(0.08),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: child,
  );
}

// ── Product data ─────────────────────────────
const List<Map<String, dynamic>> kProducts = [
  {
    'name': 'Caramel Macchiato',
    'emoji': '☕',
    'price': 350,
    'desc': 'Rich espresso with caramel foam and steamed milk.',
    'gradient': [Color(0xFF8B4513), Color(0xFFD2691E)],
    'tag': 'Popular',
  },
  {
    'name': 'Mango Swirl',
    'emoji': '🍦',
    'price': 250,
    'desc': 'Fresh mango soft serve with rainbow sprinkles.',
    'gradient': [Color(0xFFFFB3C6), Color(0xFFFFD6E0)],
    'tag': 'New',
  },
  {
    'name': 'Mocha Bliss',
    'emoji': '☕',
    'price': 320,
    'desc': 'Dark mocha espresso with whipped cream on top.',
    'gradient': [Color(0xFF4A2C2A), Color(0xFF8B6060)],
    'tag': 'Hot',
  },
  {
    'name': 'Berry Burst',
    'emoji': '🍨',
    'price': 280,
    'desc': 'Mixed berry soft serve with cookie crumble.',
    'gradient': [Color(0xFFC9B1E8), Color(0xFFE8D8FF)],
    'tag': 'Fave',
  },
  {
    'name': 'Cold Brew',
    'emoji': '🧊',
    'price': 300,
    'desc': 'Smooth cold brew over ice with oat milk.',
    'gradient': [Color(0xFF3B5998), Color(0xFF4A90D9)],
    'tag': 'Cold',
  },
  {
    'name': 'Choco Cone',
    'emoji': '🍫',
    'price': 200,
    'desc': 'Chocolate dipped wafer cone with dark choco ice cream.',
    'gradient': [Color(0xFFA8D8EA), Color(0xFFD0EFFF)],
    'tag': 'Sweet',
  },
];
