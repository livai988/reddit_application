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

    final theme = Theme.of(context);
    final score = widget.post.upVotes.length - widget.post.downVotes.length;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color:
            currentTheme.drawerTheme.backgroundColor ??
            currentTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: currentTheme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              InkWell(
                customBorder: const CircleBorder(),
                onTap: () => context.push('r/${widget.post.communityName}'),
                child: CircleAvatar(
                  backgroundImage: NetworkImage(
                    widget.post.communityProfilePic,
                  ),
                  radius: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'r/${widget.post.communityName}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => context.push('/u/${widget.post.uid}'),
                      child: Text(
                        'u/${widget.post.username}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (widget.post.uid == user?.uid)
                IconButton(
                  tooltip: 'Delete post',
                  visualDensity: VisualDensity.compact,
                  constraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 40,
                  ),
                  onPressed: isLoading ? null : () => deletePost(ref, context),
                  icon: const Icon(Icons.delete_outline),
                  color: Pallete.redColor,
                ),
            ],
          ),
          if (widget.post.awards.isNotEmpty) ...[
            const SizedBox(height: 8),
            SizedBox(
              height: 26,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.post.awards.length,
                itemBuilder: (context, index) {
                  final award = widget.post.awards[index];
                  final awardAsset = Constants.awards[award];
                  if (awardAsset == null) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Image.asset(awardAsset, height: 24),
                  );
                },
              ),
            ),
          ],
          const SizedBox(height: 10),
          Text(
            widget.post.title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          if (isTypeImage)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 440),
                  child: Image.network(
                    widget.post.link!,
                    width: double.infinity,
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return const SizedBox(
                        height: 220,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(
                          height: 180,
                          child: Center(
                            child: Icon(Icons.image_not_supported_outlined),
                          ),
                        ),
                  ),
                ),
              ),
            ),
          if (isTypeLink)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: AnyLinkPreview(
                displayDirection: UIDirection.uiDirectionHorizontal,
                link: widget.post.link!,
              ),
            ),
          if (isTypeText && (widget.post.description?.isNotEmpty ?? false))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                widget.post.description!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.45,
                ),
              ),
            ),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 4,
            runSpacing: 4,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Upvote',
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),
                    padding: EdgeInsets.zero,
                    onPressed: isGuest ? null : upvote,
                    icon: Icon(
                      Constants.up,
                      color: widget.post.upVotes.contains(user?.uid)
                          ? Pallete.blueColor
                          : null,
                    ),
                  ),
                  Text(
                    score == 0 ? 'Vote' : '$score',
                    style: theme.textTheme.labelLarge,
                  ),
                  IconButton(
                    tooltip: 'Downvote',
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),
                    padding: EdgeInsets.zero,
                    onPressed: isGuest ? null : downvote,
                    icon: Icon(
                      Constants.down,
                      color: widget.post.downVotes.contains(user?.uid)
                          ? Pallete.redColor
                          : null,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Comments',
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),
                    padding: EdgeInsets.zero,
                    onPressed: () =>
                        context.push('/post/${widget.post.id}/comments'),
                    icon: const Icon(Icons.mode_comment_outlined),
                  ),
                  Text(
                    widget.post.commentCount == 0
                        ? 'Comment'
                        : '${widget.post.commentCount}',
                    style: theme.textTheme.labelLarge,
                  ),
                ],
              ),
              ref
                  .watch(
                    getUserCommunityByNameProvider(widget.post.communityName),
                  )
                  .when(
                    data: (community) {
                      if (community.mods.contains(user?.uid)) {
                        return IconButton(
                          tooltip: 'Delete as moderator',
                          visualDensity: VisualDensity.compact,
                          constraints: const BoxConstraints(
                            minWidth: 40,
                            minHeight: 40,
                          ),
                          onPressed: isLoading
                              ? null
                              : () => deletePost(ref, context),
                          icon: const Icon(Icons.admin_panel_settings_outlined),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                    error: (error, stackTrace) =>
                        Center(child: ErrorText(text: error.toString())),
                    loading: () =>
                        const SizedBox(width: 24, height: 24, child: Loader()),
                  ),
              IconButton(
                tooltip: 'Give an award',
                visualDensity: VisualDensity.compact,
                constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                onPressed: isLoading || isGuest || userAwards.isEmpty
                    ? null
                    : () => showDialog<void>(
                        context: context,
                        builder: (dialogContext) => AlertDialog(
                          title: const Text('Give an award'),
                          content: SizedBox(
                            width: 280,
                            height: 220,
                            child: GridView.builder(
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 4,
                                    mainAxisSpacing: 8,
                                    crossAxisSpacing: 8,
                                  ),
                              itemCount: userAwards.length,
                              itemBuilder: (context, index) {
                                final award = userAwards[index];
                                final awardAsset = Constants.awards[award];
                                if (awardAsset == null) {
                                  return const SizedBox.shrink();
                                }
                                return InkWell(
                                  borderRadius: BorderRadius.circular(8),
                                  onTap: () {
                                    awardPost(award);
                                    Navigator.of(dialogContext).pop();
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Image.asset(awardAsset),
                                  ),
                                );
                              },
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(),
                              child: const Text('Cancel'),
                            ),
                          ],
                        ),
                      ),
                icon: const Icon(Icons.card_giftcard_outlined),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
