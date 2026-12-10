import 'package:any_link_preview/any_link_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/constants/constants.dart';
import 'package:reddit_application/core/utils.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/community/controller/community_controller.dart';
import 'package:reddit_application/features/post/controller/post_controller.dart';
import 'package:reddit_application/models/post_model.dart';
import 'package:reddit_application/theme/pallete.dart';

class PostCard extends ConsumerStatefulWidget {
  final PostModel post;
  const PostCard({super.key, required this.post});

  @override
  ConsumerState<PostCard> createState() => _PostCardState();
}

class _PostCardState extends ConsumerState<PostCard> {
  void deletePost(WidgetRef ref, BuildContext context) async {
    await ref.read(postControllerProvider.notifier).deletePost(widget.post);

    if (!mounted) return;

    ref
        .read(postControllerProvider)
        .whenOrNull(
          data: (_) => showSnackBar(context, 'Post Deleted Sucessfully!'),
          error: (error, stackTrace) => showSnackBar(context, error.toString()),
        );
  }

  void upvote() {
    ref.read(postControllerProvider.notifier).upvote(widget.post);
  }

  void downvote() {
    ref.read(postControllerProvider.notifier).downvote(widget.post);
  }

  void awardPost(String award) async {
    await ref
        .read(postControllerProvider.notifier)
        .awardPost(post: widget.post, award: award);

    if (!mounted) return;

    ref
        .read(postControllerProvider)
        .whenOrNull(
          error: (error, stackTrace) => showSnackBar(context, error.toString()),
        );
  }

  @override
  Widget build(BuildContext context) {
    final isTypeImage = widget.post.type == 'image';
    final isTypeText = widget.post.type == 'text';
    final isTypeLink = widget.post.type == 'link';

    final currentTheme = ref.watch(themeProvider);
    final user = ref
        .watch(userProfileProvider)
        .whenOrNull(data: (user) => user);
    final isGuest = user?.isAuthenticated == false;
    final userAwards = user?.awards ?? const <String>[];
    final isLoading = ref.watch(postControllerProvider).isLoading;

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: currentTheme.drawerTheme.backgroundColor,
          ),
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 16,
                      ).copyWith(right: 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () => context.push(
                                      'r/${widget.post.communityName}',
                                    ),
                                    child: CircleAvatar(
                                      backgroundImage: NetworkImage(
                                        widget.post.communityProfilePic,
                                      ),
                                      radius: 16,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsetsGeometry.only(
                                      left: 8,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'r/${widget.post.communityName}',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () => context.push(
                                            '/u/${widget.post.uid}',
                                          ),
                                          child: Text(
                                            'u/${widget.post.username}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              if (widget.post.uid == user?.uid)
                                IconButton(
                                  onPressed: isLoading
                                      ? null
                                      : () => deletePost(ref, context),
                                  icon: const Icon(Icons.delete),
                                  color: Pallete.redColor,
                                ),
                            ],
                          ),
                          Builder(
                            builder: (context) {
                              if (widget.post.awards.isNotEmpty) {
                                return SizedBox(
                                  height: 25,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: widget.post.awards.length,
                                    itemBuilder: (context, index) {
                                      final award = widget.post.awards[index];
                                      final awardAsset =
                                          Constants.awards[award];
                                      if (awardAsset == null) {
                                        return const SizedBox.shrink();
                                      }
                                      return Image.asset(
                                        awardAsset,
                                        height: 23,
                                      );
                                    },
                                  ),
                                );
                              }
                              return SizedBox.shrink();
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Text(
                              widget.post.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          if (isTypeImage)
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.35,
                              width: double.infinity,
                              child: Image.network(
                                widget.post.link!,
                                fit: BoxFit.cover,
                              ),
                            ),
                          if (isTypeLink)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                              ),
                              child: SizedBox(
                                child: AnyLinkPreview(
                                  displayDirection:
                                      UIDirection.uiDirectionHorizontal,
                                  link: widget.post.link!,
                                ),
                              ),
                            ),
                          if (isTypeText)
                            Container(
                              alignment: Alignment.bottomLeft,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15.0,
                                ),
                                child: Text(
                                  widget.post.description ?? '',
                                  style: const TextStyle(color: Colors.grey),
                                ),
                              ),
                            ),
                          Row(
                            children: [
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: isGuest ? () {} : upvote,
                                    icon: Icon(
                                      Constants.up,
                                      color:
                                          widget.post.upVotes.contains(
                                            user?.uid,
                                          )
                                          ? Pallete.blueColor
                                          : null,
                                    ),
                                  ),
                                  Text(
                                    '${widget.post.upVotes.length - widget.post.downVotes.length == 0 ? 'Vote' : widget.post.upVotes.length - widget.post.downVotes.length}',
                                    style: const TextStyle(fontSize: 17),
                                  ),
                                  IconButton(
                                    onPressed: isGuest ? () {} : downvote,
                                    icon: Icon(
                                      Constants.down,
                                      color:
                                          widget.post.downVotes.contains(
                                            user?.uid,
                                          )
                                          ? Pallete.redColor
                                          : null,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () => context.push(
                                      '/post/${widget.post.id}/comments',
                                    ),
                                    icon: Icon(
                                      Icons.comment,
                                      color:
                                          widget.post.upVotes.contains(
                                            user?.uid,
                                          )
                                          ? Pallete.redColor
                                          : null,
                                    ),
                                  ),
                                  Text(
                                    '${widget.post.commentCount == 0 ? 'Comment' : widget.post.commentCount}',
                                    style: const TextStyle(fontSize: 17),
                                  ),
                                ],
                              ),
                              ref
                                  .watch(
                                    getUserCommunityByNameProvider(
                                      widget.post.communityName,
                                    ),
                                  )
                                  .when(
                                    data: (community) {
                                      if (community.mods.contains(user?.uid)) {
                                        return IconButton(
                                          onPressed: () =>
                                              deletePost(ref, context),
                                          icon: const Icon(
                                            Icons.admin_panel_settings,
                                          ),
                                        );
                                      } else {
                                        return SizedBox.shrink();
                                      }
                                    },
                                    error: (error, stackTrace) => Center(
                                      child: ErrorText(text: error.toString()),
                                    ),
                                    loading: () =>
                                        const Center(child: Loader()),
                                  ),
                              IconButton(
                                onPressed: isGuest
                                    ? () {}
                                    : () => showDialog(
                                        context: context,
                                        builder: (context) {
                                          return Dialog(
                                            child: Padding(
                                              padding: const EdgeInsets.all(20),
                                              child: GridView.builder(
                                                shrinkWrap: true,
                                                gridDelegate:
                                                    SliverGridDelegateWithFixedCrossAxisCount(
                                                      crossAxisCount: 4,
                                                    ),
                                                itemCount: userAwards.length,
                                                itemBuilder: (context, index) {
                                                  final award =
                                                      userAwards[index];
                                                  final awardAsset =
                                                      Constants.awards[award];
                                                  if (awardAsset == null) {
                                                    return const SizedBox.shrink();
                                                  }

                                                  return Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          10.0,
                                                        ),
                                                    child: Image.asset(
                                                      awardAsset,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                icon: const Icon(Icons.card_giftcard_outlined),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
