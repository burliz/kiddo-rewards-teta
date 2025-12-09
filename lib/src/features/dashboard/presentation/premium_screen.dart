import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0A1B69), Color(0xFF3F76E5)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(LucideIcons.x, color: Colors.white),
                  onPressed: () => context.pop(),
                ),
              ),
              const SizedBox(height: 20),
              const Icon(LucideIcons.crown, size: 80, color: Colors.amber)
                  .animate()
                  .scale(duration: 600.ms, curve: Curves.easeOutBack),
              const SizedBox(height: 20),
              Text(
                'Unlock Premium',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Get unlimited access to all features',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 40),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  child: Column(
                    children: [
                      _buildBenefit(LucideIcons.users, 'Unlimited Children'),
                      _buildBenefit(LucideIcons.listTodo, 'Unlimited Tasks'),
                      _buildBenefit(LucideIcons.star, 'Premium Avatars'),
                      _buildBenefit(LucideIcons.cloud, 'Cloud Backup'),
                      const SizedBox(height: 30),
                      Row(
                        children: [
                          Expanded(child: _buildPricingOption('Monthly', '\$4.99', false)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildPricingOption('Yearly', '\$39.99', true)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildPricingOption('Lifetime', '\$99.99', false, fullWidth: true),
                      const Spacer(),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () {},
                        child: const Text('Upgrade Now', style: TextStyle(fontSize: 18)),
                      ).animate().shimmer(delay: 1.seconds, duration: 2.seconds),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'Restore Purchases',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBenefit(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFE0E7FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: const Color(0xFF3F76E5), size: 20),
          ),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildPricingOption(String title, String price, bool isPopular, {bool fullWidth = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: fullWidth ? double.infinity : null,
      decoration: BoxDecoration(
        border: Border.all(
          color: isPopular ? const Color(0xFF3F76E5) : Colors.grey[300]!,
          width: isPopular ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(16),
        color: isPopular ? const Color(0xFFE0E7FF).withOpacity(0.3) : Colors.transparent,
      ),
      child: Column(
        children: [
          if (isPopular)
            const Text(
              'Save 40%',
              style: TextStyle(color: Color(0xFF3F76E5), fontSize: 10, fontWeight: FontWeight.bold),
            ),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(price, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
