import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hibly/src/core/theme/app_theme.dart';
import 'package:hibly/src/features/auth/presentation/auth_controller.dart';
import 'package:hibly/src/features/onboarding/presentation/onboarding_page.dart';
import 'package:hibly/src/features/auth/presentation/login_page.dart';
import 'package:hibly/src/features/auth/presentation/profile_setup_page.dart';
import 'package:hibly/src/features/habits/presentation/home_page.dart';
import 'package:hibly/src/features/habits/presentation/add_habit_page.dart';
import 'package:hibly/src/features/habits/presentation/habits_list_page.dart';
import 'package:hibly/src/features/habits/presentation/habit_details_page.dart';
import 'package:hibly/src/features/groups/presentation/create_group_page.dart';
import 'package:hibly/src/features/groups/presentation/group_details_page.dart';
import 'package:hibly/src/features/settings/presentation/settings_page.dart';
import 'package:hibly/src/features/notifications/presentation/notifications_page.dart';
import 'package:hibly/src/features/premium/presentation/premium_page.dart';
import 'package:hibly/src/features/groups/presentation/groups_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authControllerProvider);

  return GoRouter(
    initialLocation: '/onboarding',
    redirect: (context, state) {
      final isLoading = authState.isLoading;
      final isAuthenticated = authState.value != null;

      final isGoingToLogin = state.uri.toString() == '/login';
      final isGoingToOnboarding = state.uri.toString() == '/onboarding';

      // If loading, maybe show splash? For now, do nothing or let it be.
      if (isLoading) return null;

      if (!isAuthenticated) {
        if (isGoingToLogin || isGoingToOnboarding) return null;
        return '/onboarding';
      }

      if (isAuthenticated) {
        if (isGoingToLogin || isGoingToOnboarding) return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(
        path: '/profile-setup',
        builder: (context, state) => const ProfileSetupPage(),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomePage()),
      GoRoute(
        path: '/add-habit',
        builder: (context, state) => const AddHabitPage(),
      ),
      GoRoute(
        path: '/habits',
        builder: (context, state) => const HabitsListPage(),
      ),
      GoRoute(
        path: '/habit-details',
        builder: (context, state) => const HabitDetailsPage(),
      ),
      GoRoute(path: '/groups', builder: (context, state) => const GroupsPage()),
      GoRoute(
        path: '/create-group',
        builder: (context, state) => const CreateGroupPage(),
      ),
      GoRoute(
        path: '/groups/:id',
        builder: (context, state) {
          final groupId = state.pathParameters['id']!;
          return GroupDetailsPage(groupId: groupId);
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsPage(),
      ),
      GoRoute(
        path: '/premium',
        builder: (context, state) => const PremiumPage(),
      ),
    ],
  );
});

class HiblyApp extends ConsumerWidget {
  const HiblyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Hibly',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
