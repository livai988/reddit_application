import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/comman/sign_in_button.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/community/controller/community_controller.dart';

class CommunityListDrawer extends ConsumerWidget {
  const CommunityListDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref
        .watch(userProfileProvider)
        .whenOrNull(data: (user) => user);
    final isGuest = user?.isAuthenticated == false;
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            isGuest
                ? SignInButton(isFromLogin: false)
                : ListTile(
                    title: const Text('Create a community'),
                    leading: const Icon(Icons.add),
                    onTap: () {
                      context.push('/create-community');
                    },
                  ),
            if (!isGuest)
              ref
                  .watch(getUserCommunitiesProvider)
                  .when(
                    data: (communities) => Expanded(
                      child: ListView.builder(
                        itemCount: communities.length,
                        itemBuilder: (context, index) {
                          final community = communities[index];
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(community.avatar),
                            ),
                            title: Text('r/${community.name}'),
                            onTap: () {
                              context.push('/r/${community.name}');
                            },
                          );
                        },
                      ),
                    ),
                    error: (error, stackTrace) {
                      print('Error: $error');
                      print('Stack Trace: $stackTrace');
                      return Center(child: ErrorText(text: error.toString()));
                    },
                    loading: () => const Center(child: Loader()),
                  ),
          ],
        ),
      ),
    );
  }
}
