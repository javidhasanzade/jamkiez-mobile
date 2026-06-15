import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:jamkiez_mobile/app/router/app_routes.dart';
import 'package:jamkiez_mobile/features/onboarding/presentation/onboarding_screen.dart';
import 'package:jamkiez_mobile/features/profile/presentation/create_profile_screen.dart';
import 'package:jamkiez_mobile/features/splash/presentation/splash_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.createProfile,
        builder: (context, state) => const CreateProfileScreen(),
      ),
    ],
  );
});
