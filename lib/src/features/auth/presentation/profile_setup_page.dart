import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hibly/src/core/widgets/hibly_button.dart';
import 'package:hibly/src/core/theme/app_colors.dart';
import 'package:hibly/src/features/auth/presentation/auth_controller.dart';

class ProfileSetupPage extends ConsumerStatefulWidget {
  const ProfileSetupPage({super.key});

  @override
  ConsumerState<ProfileSetupPage> createState() => _ProfileSetupPageState();
}

class _ProfileSetupPageState extends ConsumerState<ProfileSetupPage> {
  final TextEditingController _usernameController = TextEditingController();
  final List<String> _interests = [
    "Health",
    "Fitness",
    "Reading",
    "Meditation",
    "Productivity",
    "Art",
    "Coding",
    "Finance",
  ];
  final Set<String> _selectedInterests = {};

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading;

    ref.listen(authControllerProvider, (previous, next) {
      if (!next.isLoading && !next.hasError) {
        // Assuming success if not loading and no error after action
        // But completeProfile updates state.
        // We can just navigate on button press await?
        // Or listen to a side effect?
        // For simplicity, let's just navigate here if we are sure it was a profile update.
        // But authController handles login too.
        // Let's just use the button callback for navigation if we await.
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Setup Profile")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.zinc100,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.zinc200),
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        size: 48,
                        color: AppColors.zinc400,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: AppColors.zinc900,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt_rounded,
                          size: 16,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Text("Username", style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 8),
              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(hintText: "@username"),
              ),
              const SizedBox(height: 32),
              Text("Interests", style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _interests.map((interest) {
                  final isSelected = _selectedInterests.contains(interest);
                  return FilterChip(
                    label: Text(interest),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedInterests.add(interest);
                        } else {
                          _selectedInterests.remove(interest);
                        }
                      });
                    },
                    backgroundColor: AppColors.white,
                    selectedColor: AppColors.zinc900,
                    labelStyle: TextStyle(
                      color: isSelected ? AppColors.white : AppColors.zinc900,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.zinc900
                            : AppColors.zinc200,
                      ),
                    ),
                    showCheckmark: false,
                  );
                }).toList(),
              ),
              const SizedBox(height: 48),
              HiblyButton(
                text: "Complete Setup",
                fullWidth: true,
                isLoading: isLoading,
                onPressed: () async {
                  if (_usernameController.text.isNotEmpty) {
                    await ref
                        .read(authControllerProvider.notifier)
                        .completeProfile(_usernameController.text);
                    if (context.mounted) {
                      context.go('/home');
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
