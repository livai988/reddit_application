import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/utils.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/home/delegates/search_community_delegate.dart';
import 'package:reddit_application/features/home/drawers/community_list_drawer.dart';
import 'package:reddit_application/features/home/drawers/profile_drawer.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void displayDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  void displayEndDrawer() {
    _scaffoldKey.currentState?.openEndDrawer();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authControllerProvider, (_, state) {
      state.whenOrNull(
        error: (error, stackTrace) => showSnackBar(context, error.toString()),
      );
    });

    final profileState = ref.watch(userProfileProvider);
    final user = profileState.whenOrNull(data: (user) => user);
    final isGuest = user?.isAuthenticated == false;
    final authActionLoading = ref.watch(authControllerProvider).isLoading;

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                displayDrawer();
              },
            );
          },
        ),
        title: const Text('Home'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () async {
              await showSearch<String?>(
                context: context,
                delegate: SearchCommunityDelegate(),
              );
            },
          ),
          if (user != null)
            IconButton(
              icon: CircleAvatar(
                backgroundImage: NetworkImage(user.profilePic),
              ),
              onPressed: () => displayEndDrawer(),
            ),
          IconButton(
            tooltip: 'Sign out',
            onPressed: authActionLoading
                ? null
                : () => ref.read(authControllerProvider.notifier).signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      drawer: const CommunityListDrawer(),
      endDrawer: isGuest ? null : const ProfileDrawer(),
      body: profileState.when(
        data: (user) => user == null
            ? const Center(child: Loader())
            : const SizedBox.expand(),
        error: (error, stackTrace) =>
            Center(child: ErrorText(text: error.toString())),
        loading: () => const Center(child: Loader()),
      ),
    );
  }
}
