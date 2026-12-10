import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';

class MainNavigationScreen extends ConsumerWidget {
  const MainNavigationScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref
        .watch(userProfileProvider)
        .whenOrNull(data: (user) => user);
    final isGuest = user?.isAuthenticated == false;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: isGuest
          ? null
          : BottomNavigationBar(
              selectedItemColor: Theme.of(context).colorScheme.primary,
              unselectedItemColor: Theme.of(context)
                  .colorScheme
                  .onSurfaceVariant,
              currentIndex: navigationShell.currentIndex,
              onTap: _onDestinationSelected,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(
                  icon: Icon(Icons.add_box_outlined),
                  label: 'Post',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.dynamic_feed),
                  label: 'Feed',
                ),
              ],
            ),
    );
  }
}
