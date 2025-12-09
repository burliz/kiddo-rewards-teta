import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kiddo_rewards/src/features/dashboard/presentation/home_screen.dart';
import 'package:kiddo_rewards/src/features/onboarding/presentation/onboarding_screen.dart';
import 'package:kiddo_rewards/src/features/tasks/presentation/tasks_screen.dart';
import 'package:kiddo_rewards/src/features/rewards/presentation/rewards_screen.dart';
import 'package:kiddo_rewards/src/features/settings/presentation/settings_screen.dart';
import 'package:kiddo_rewards/src/features/dashboard/presentation/add_child_screen.dart';
import 'package:kiddo_rewards/src/features/dashboard/presentation/premium_screen.dart';
import 'package:kiddo_rewards/src/features/dashboard/presentation/splash_screen.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/add-child',
        builder: (context, state) => const AddChildScreen(),
      ),
      GoRoute(
        path: '/tasks',
        builder: (context, state) => const TasksScreen(),
      ),
      GoRoute(
        path: '/rewards',
        builder: (context, state) => const RewardsScreen(),
      ),
      GoRoute(
        path: '/premium',
        builder: (context, state) => const PremiumScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});