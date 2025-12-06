import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hibly/src/core/widgets/hibly_button.dart';
import 'package:hibly/src/core/theme/app_colors.dart';
import 'package:hibly/src/features/auth/presentation/auth_controller.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading;

    // Listen for auth state changes to navigate
    ref.listen(authControllerProvider, (previous, next) {
      if (next.hasValue && next.value != null) {
        // User logged in
        context.go('/home'); // Or profile-setup if new user
      } else if (next.hasError) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Login failed: ${next.error}')));
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Text(
                "Welcome back",
                style: Theme.of(
                  context,
                ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                "Sign in to sync your habits across devices.",
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: AppColors.zinc500),
              ),
              const SizedBox(height: 48),
              HiblyButton(
                text: "Continue with Google",
                variant: ButtonVariant.outline,
                fullWidth: true,
                isLoading: isLoading,
                icon: const Icon(Icons.g_mobiledata_rounded, size: 24),
                onPressed: () {
                  ref.read(authControllerProvider.notifier).loginWithGoogle();
                },
              ),
              const SizedBox(height: 16),
              HiblyButton(
                text: "Continue with Apple",
                variant: ButtonVariant.outline,
                fullWidth: true,
                isLoading: isLoading,
                icon: const Icon(Icons.apple, size: 24),
                onPressed: () {
                  ref.read(authControllerProvider.notifier).loginWithApple();
                },
              ),
              const Spacer(),
              Center(
                child: Text(
                  "By continuing, you agree to our Terms & Privacy Policy.",
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.zinc500),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
