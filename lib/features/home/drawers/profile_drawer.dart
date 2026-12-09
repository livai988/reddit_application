import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/core/enums/enum.dart' as app_theme;
import 'package:reddit_application/core/utils.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/models/user_models.dart';
import 'package:reddit_application/theme/pallete.dart';

class ProfileDrawer extends ConsumerWidget {
  const ProfileDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProfileProvider);
    return SafeArea(
      child: Drawer(
        child: user.when(
          data: (UserModel? user) {
            return Column(
              children: [
                CircleAvatar(backgroundImage: NetworkImage(user!.profilePic)),
                const SizedBox(height: 20),
                Text(
                  'u/${user.name}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                const Divider(),
                ListTile(
                  title: const Text('My Profile'),
                  leading: const Icon(Icons.person),
                  onTap: () => context.push('/u/${user.uid}'),
                ),
                ListTile(
                  title: const Text('Log Out'),
                  leading: const Icon(Icons.logout),
                  onTap: () =>
                      ref.read(authControllerProvider.notifier).signOut(),
                ),
                SwitchListTile.adaptive(
                  title: const Text('Dark mode'),
                  value: ref.watch(themeProvider).brightness == Brightness.dark,
                  onChanged: (isDarkMode) async {
                    try {
                      await ref
                          .read(themeProvider.notifier)
                          .setThemeMode(
                            isDarkMode
                                ? app_theme.ThemeMode.dark
                                : app_theme.ThemeMode.light,
                          );
                    } catch (error) {
                      if (context.mounted) {
                        showSnackBar(context, 'Could not save theme: $error');
                      }
                    }
                  },
                ),
              ],
            );
          },
          error: (err, stracktrace) =>
              Center(child: ErrorText(text: err.toString())),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }
}
