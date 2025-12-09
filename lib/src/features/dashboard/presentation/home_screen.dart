import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kiddo_rewards/src/common_widgets/bottom_nav_bar.dart';
import 'package:kiddo_rewards/src/core/providers/data_providers.dart';
import 'package:kiddo_rewards/src/features/dashboard/presentation/widgets/child_card.dart';
import 'package:lucide_icons/lucide_icons.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final children = ref.watch(childrenProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFE0E7FF),
                    ),
                    child: const Icon(LucideIcons.user, color: Color(0xFF3F76E5)),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Kiddo Rewards',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A1B69),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(LucideIcons.crown, color: Colors.amber),
                    onPressed: () => context.push('/premium'),
                  ),
                ],
              ),
            ),
            
            // Children Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'My Children',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A1B69),
                    ),
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF3F76E5),
                    ),
                    icon: const Icon(LucideIcons.plus, size: 16),
                    label: const Text('Add Child'),
                    onPressed: () => context.push('/add-child'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 240,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: children.length,
                separatorBuilder: (context, index) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  return ChildCard(
                    child: children[index],
                    onTap: () {
                      // Navigate or select child
                    },
                  );
                },
              ),
            ),
            
            const Spacer(),
            const CustomBottomNavBar(currentIndex: 0),
          ],
        ),
      ),
    );
  }
}
