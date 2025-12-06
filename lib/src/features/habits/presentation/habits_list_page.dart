import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hibly/src/features/habits/presentation/habit_controller.dart';
import 'package:hibly/src/features/habits/presentation/widgets/habit_card.dart';

class HabitsListPage extends ConsumerStatefulWidget {
  const HabitsListPage({super.key});

  @override
  ConsumerState<HabitsListPage> createState() => _HabitsListPageState();
}

class _HabitsListPageState extends ConsumerState<HabitsListPage> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Daily', 'Weekly'];
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final habitsState = ref.watch(habitsProvider);
    final todayEntriesState = ref.watch(todayEntriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Habits"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: () => context.push('/add-habit'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Search habits...",
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: _filters.map((filter) {
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(filter),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      }
                    },
                    backgroundColor: theme.colorScheme.surface,
                    selectedColor: theme.colorScheme.primary,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.onSurface,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? theme.colorScheme.primary
                            : theme.dividerColor,
                      ),
                    ),
                    showCheckmark: false,
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: habitsState.when(
              data: (habits) {
                var filteredHabits = habits;

                // Filter by type
                if (_selectedFilter != 'All') {
                  filteredHabits = filteredHabits
                      .where((h) => h.frequency == _selectedFilter)
                      .toList();
                }

                // Filter by search
                if (_searchController.text.isNotEmpty) {
                  filteredHabits = filteredHabits
                      .where(
                        (h) => h.title.toLowerCase().contains(
                          _searchController.text.toLowerCase(),
                        ),
                      )
                      .toList();
                }

                if (filteredHabits.isEmpty) {
                  return Center(
                    child: Text(
                      "No habits found",
                      style: TextStyle(color: theme.disabledColor),
                    ),
                  );
                }

                final todayEntries = todayEntriesState.value ?? [];

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: filteredHabits.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final habit = filteredHabits[index];
                    final isCompleted = todayEntries.any(
                      (entry) => entry.habitId == habit.id,
                    );

                    return HabitCard(
                      title: habit.title,
                      subtitle:
                          "${habit.frequency} • ${habit.timeOfDay ?? 'Anytime'}",
                      isCompleted: isCompleted,
                      icon: Icons.star_rounded, // TODO: Dynamic icon
                      onTap: () => context.push('/habits/${habit.id}'),
                      onToggle: () {
                        ref
                            .read(habitCompletionControllerProvider)
                            .toggleCompletion(habit.id, !isCompleted);
                      },
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text("Error: $e")),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: theme.colorScheme.surface,
        indicatorColor: theme.colorScheme.secondaryContainer,
        selectedIndex: 1, // Habits tab
        onDestinationSelected: (index) {
          if (index == 0) context.go('/home');
          if (index == 2) context.go('/groups');
          if (index == 3) context.go('/settings');
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_rounded),
            label: 'Habits',
          ),
          NavigationDestination(
            icon: Icon(Icons.group_outlined),
            selectedIcon: Icon(Icons.group_rounded),
            label: 'Groups',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
