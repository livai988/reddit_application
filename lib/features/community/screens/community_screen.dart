import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/comman/post_card.dart';
import 'package:reddit_application/core/utils.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/community/controller/community_controller.dart';
import 'package:reddit_application/models/community_model.dart';

class CommunityScreen extends ConsumerStatefulWidget {
  final String name;
  const CommunityScreen({super.key, required this.name});

  @override
  ConsumerState<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends ConsumerState<CommunityScreen> {
  Future<void> joinCommunity(Community community) async {
    final uid = ref
        .read(userProfileProvider)
        .whenOrNull(data: (user) => user!.uid);

    final isAlreadyJoined = community.members.contains(uid);
    await ref
        .read(communityControllerProvider.notifier)
        .joinCommunity(community);

    if (!mounted) return;

    ref
        .read(communityControllerProvider)
        .whenOrNull(
          data: (_) {
            showSnackBar(
              context,
              isAlreadyJoined
                  ? 'Successfully left the community'
                  : 'Successfully joined the community',
            );
          },
          error: (error, stackTrace) {
            showSnackBar(context, error.toString());
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref
        .watch(userProfileProvider)
        .whenOrNull(data: (user) => user);
    final uid = user?.uid;
    final isGuest = user?.isAuthenticated == false;
    final isJoining = ref.watch(communityControllerProvider).isLoading;
    return Scaffold(
      body: ref
          .watch(getUserCommunityByNameProvider(widget.name))
          .when(
            data: (community) => NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverAppBar(
                    expandedHeight: 150,
                    floating: true,
                    snap: true,
                    flexibleSpace: Stack(
                      children: [
                        Positioned.fill(
                          child: Image(
                            image: NetworkImage(community.banner),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        Align(
                          alignment: Alignment.topLeft,
                          child: CircleAvatar(
                            backgroundImage: NetworkImage(community.avatar),
                            radius: 35,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'r/${community.name}',
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (!isGuest)
                              community.mods.contains(uid)
                                  ? OutlinedButton(
                                      onPressed: () {
                                        context.push(
                                          '/mod-tools/${widget.name}',
                                        );
                                      },
                                      style: OutlinedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 35,
                                        ),
                                      ),
                                      child: const Text('Mod Tools'),
                                    )
                                  : OutlinedButton(
                                      onPressed: isJoining
                                          ? null
                                          : () => joinCommunity(community),
                                      style: OutlinedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 35,
                                        ),
                                      ),
                                      child: Text(
                                        community.members.contains(uid)
                                            ? 'Joined'
                                            : 'Join',
                                      ),
                                    ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text('${community.members.length} members'),
                        ),
                      ]),
                    ),
                  ),
                ];
              },
              body: ref
                  .watch(getCommunityPostsProvider(community.name))
                  .when(
                    data: (posts) => ListView.builder(
                      itemCount: posts.length,
                      itemBuilder: (context, index) {
                        return PostCard(post: posts[index]);
                      },
                    ),
                    error: (error, stackTrace) =>
                        Center(child: ErrorText(text: error.toString())),
                    loading: () => const Center(child: Loader()),
                  ),
            ),
            error: (error, stackTrace) =>
                Center(child: ErrorText(text: error.toString())),
            loading: () => const Center(child: Loader()),
          ),
    );
  }
}
