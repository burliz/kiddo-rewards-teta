# Kiddo Rewards

Kiddo Rewards is a gamified task and habit tracking mobile application for parents and children. It allows parents to assign tasks, track progress, and reward their children with stars that can be redeemed for prizes.

## Tech Stack

- **Framework**: Flutter (Material 3)
- **State Management**: Riverpod (NotifierProvider)
- **Navigation**: GoRouter
- **Icons**: Lucide Icons
- **Fonts**: Google Fonts (Nunito)
- **Animations**: flutter_animate

## Architecture

The project follows a **Feature-first** architecture:
- `lib/src/features/`: Contains feature-specific code (UI, logic).
  - `dashboard/`: Home, Splash, Add Child, Premium.
  - `tasks/`: Task list and management.
  - `rewards/`: Rewards shop.
  - `onboarding/`: Onboarding flow.
  - `settings/`: App settings.
- `lib/src/core/`: Core utilities (Router, Providers, Theme).
- `lib/src/common/`: Shared models and widgets.
- `lib/src/common_widgets/`: Reusable UI components (e.g., BottomNavBar).

## Features

- **Splash Screen**: Animated neon logo.
- **Onboarding**: 3-step introduction.
- **Home Dashboard**: View children, add new children, view star balance.
- **Tasks**: List of daily tasks with completion toggle and star rewards.
- **Rewards**: Shop for redeeming stars for real-world rewards.
- **Premium**: Subscription paywall mockup.
- **Settings**: Manage account and preferences.

## Setup

1.  Ensure Flutter is installed.
2.  Run `flutter pub get`.
3.  Run `flutter run`.

## Notes

- The app uses a mock data provider (`lib/src/core/providers/data_providers.dart`) for demonstration purposes.
- UI uses soft gradients and rounded shapes to appeal to children.
