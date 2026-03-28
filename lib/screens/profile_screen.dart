// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kCream,
      body: Column(
        children: [
          // ── Hero ─────────────────────────
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: kHeroGradient,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(36),
                bottomRight: Radius.circular(36),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
                child: Column(
                  children: [
                    // Back button
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 40, height: 40,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: const Icon(Icons.arrow_back_ios_new,
                                size: 16, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Avatar
                    Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        color: kGold,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: Colors.white.withOpacity(0.4), width: 3),
                      ),
                      child: const Center(
                        child: Text('👤', style: TextStyle(fontSize: 38)),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Name
                    Text('Ahmed Khan', style: kHeadingWhite(22)),
                    const SizedBox(height: 4),
                    const Text('+92 300 1234567',
                        style: TextStyle(
                            fontSize: 14, color: Color(0xCCFDF6EC))),
                    const SizedBox(height: 14),

                    // Stats row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _statBadge('☕', '42 Orders'),
                        const SizedBox(width: 10),
                        _statBadge('⭐', 'Member 2024'),
                        const SizedBox(width: 10),
                        _statBadge('❤️', '12 Saved'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Menu items ────────────────────
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _menuItem('📦', 'My Orders', () {}),
                _menuItem('📍', 'Saved Addresses', () {}),
                _menuItem('🔔', 'Notifications', () {}),
                _menuItem('⭐', 'Rate the App', () {}),
                _menuItem('🆘', 'Help & Support', () {}),
                const SizedBox(height: 8),
                // Logout
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEEEE),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      children: [
                        Text('🚪', style: TextStyle(fontSize: 20)),
                        SizedBox(width: 14),
                        Text('Logout',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFE53935))),
                        Spacer(),
                        Icon(Icons.chevron_right,
                            color: Color(0xFFE53935), size: 20),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text('BrewScoop v1.0.0 · Made with ☕',
                      style: TextStyle(fontSize: 11, color: kTextGrey)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statBadge(String emoji, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 12)),
          const SizedBox(width: 4),
          Text(label,
              style: const TextStyle(
                  fontSize: 11,
                  color: Colors.white70,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _menuItem(String emoji, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: kBrownDark.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 2))
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 38, height: 38,
              decoration: BoxDecoration(
                color: kCreamDark,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                  child: Text(emoji, style: const TextStyle(fontSize: 18))),
            ),
            const SizedBox(width: 14),
            Text(label,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: kTextDark)),
            const Spacer(),
            const Icon(Icons.chevron_right, color: kTextGrey, size: 20),
          ],
        ),
      ),
    );
  }
}
