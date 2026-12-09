import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/auth/screens/login_screen.dart';
import 'package:reddit_application/features/community/screens/add_mods_screen.dart';
import 'package:reddit_application/features/community/screens/community_screen.dart';
import 'package:reddit_application/features/community/screens/create_community.dart';
import 'package:reddit_application/features/community/screens/edit_community_screen.dart';
import 'package:reddit_application/features/community/screens/mods_tools_screen.dart';
import 'package:reddit_application/features/feed/feed_screen.dart';
import 'package:reddit_application/features/home/screens/main_navigation_screen.dart';
import 'package:reddit_application/features/home/screens/home_screen.dart';
import 'package:reddit_application/features/post/screens/add_post_screen.dart';
import 'package:reddit_application/features/post/screens/add_post_type_screen.dart';
import 'package:reddit_application/features/post/screens/comment_screen.dart';
import 'package:reddit_application/features/user/screens/edit_profile_screen.dart';
import 'package:reddit_application/features/user/screens/user_profile_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'routers.g.dart';

class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen(authStateChangeProvider, (_, _) {
      notifyListeners();
    });
    _ref.listen(userProfileProvider, (_, _) {
      notifyListeners();
    });
  }
}

@riverpod
RouterNotifier routerNotifier(Ref ref) {
  final notifier = RouterNotifier(ref);
  ref.onDispose(notifier.dispose);
  return notifier;
}

@riverpod
GoRouter routers(Ref ref) {
  final notifier = ref.watch(routerProvider);

  final router = GoRouter(
    initialLocation: '/login',
    refreshListenable: notifier,
    redirect: (context, state) {
      final authState = ref.read(authStateChangeProvider);

      if (authState.isLoading || authState.hasError) {
        return null;
      }

      final user = authState.whenOrNull(data: (user) => user);
      final isLoggingIn = state.matchedLocation == '/login';

      if (user == null) {
        return isLoggingIn ? null : '/login';
      }

      final profileState = ref.read(userProfileProvider);
      if (profileState.isLoading) {
        return null;
      }
      if (profileState.hasError) return isLoggingIn ? '/' : null;
      if (profileState.whenOrNull(data: (profile) => profile) == null) {
        return isLoggingIn ? null : '/login';
      }

      return isLoggingIn ? '/' : null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainNavigationScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/post',
                builder: (context, state) => const AddPostScreen(),
                routes: [
                  GoRoute(
                    path: ':postId/comments',
                    builder: (context, state) =>
                        CommentScreen(postId: state.pathParameters['postId']!),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/feed',
                builder: (context, state) => const FeedScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/create-community',
        builder: (context, state) => const CreateCommunityScreen(),
      ),
      GoRoute(
        path: '/r/:name',
        builder: (context, state) {
          final name = state.pathParameters['name']!;
          return CommunityScreen(name: name);
        },
      ),
      GoRoute(
        path: '/mod-tools/:name',
        builder: (context, state) =>
            ModsToolsScreen(name: state.pathParameters['name']!),
      ),
      GoRoute(
        path: '/edit-community/:name',
        builder: (context, state) =>
            EditCommunityScreen(name: state.pathParameters['name']!),
      ),
      GoRoute(
        path: '/add-mods/:name',
        builder: (context, state) =>
            AddModsScreen(name: state.pathParameters['name']!),
      ),
      GoRoute(
        path: '/u/:uid',
        builder: (context, state) {
          final uid = state.pathParameters['uid']!;
          return UserProfileScreen(uid: uid);
        },
      ),
      GoRoute(
        path: '/edit-profile/:uid',
        builder: (context, state) =>
            EditProfileScreen(uid: state.pathParameters['uid']!),
      ),
      GoRoute(
        path: '/add-post/:type',
        builder: (context, state) =>
            AddPostTypeScreen(type: state.pathParameters['type']!),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}
