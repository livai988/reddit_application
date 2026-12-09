import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/comman/post_card.dart';
import 'package:reddit_application/features/community/controller/community_controller.dart';
import 'package:reddit_application/features/post/controller/post_controller.dart';

class FeedScreen extends ConsumerWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(getUserCommunitiesProvider)
        .when(
          data: (communities) => ref
              .watch(userPostsProvider(communities))
              .when(
                data: (posts) => ListView.builder(
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];

                    return PostCard(post: post);
                  },
                ),
                error: (error, stackTrace) =>
                    Center(child: ErrorText(text: error.toString())),
                loading: () => const Center(child: Loader()),
              ),
          error: (error, stackTrace) =>
              Center(child: ErrorText(text: error.toString())),
          loading: () => const Center(child: Loader()),
        );
  }
}
