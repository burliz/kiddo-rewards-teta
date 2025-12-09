# Kiddo Rewards

Kiddo Rewards is a Flutter mobile application designed to gamify parenting by allowing parents to assign tasks and rewards to their children.

## Tech Stack
- **Framework:** Flutter
- **Language:** Dart
- **State Management:** Flutter Riverpod
- **Routing:** GoRouter
- **Persistence:** Shared Preferences (Local Storage)
- **UI:** Material 3 with Custom Theme
- **Animations:** Flutter Animate

## Architecture
The app follows a feature-first architecture:
- `lib/core`: Shared resources (theme, router, providers).
- `lib/features`: Feature-specific code (UI, logic).
- `lib/models`: Data models.

## Features
1. **Splash Screen:** Animated logo with gradient background.
2. **Onboarding:** 4-step guide for new users.
3. **Home:** Dashboard managing multiple children profiles.
4. **Child Profile:**
   - Manage tasks (assign points).
   - Manage rewards (redeem points).
5. **Premium:** Subscription paywall UI.

## Routes
- `/splash` (Public)
- `/onboarding` (Public)
- `/home` (Private)
- `/child/:id` (Private)
- `/premium` (Private)

## Data Storage
Currently uses `shared_preferences` for storing:
- `children`: List of child profiles.
- `tasks`: List of tasks.
- `rewards`: List of rewards.
- `onboarding_seen`: Boolean flag.

Future integration planned for Supabase.
