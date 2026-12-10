import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reddit_application/core/comman/comment_card.dart';
import 'package:reddit_application/core/comman/error_text.dart';
import 'package:reddit_application/core/comman/loader.dart';
import 'package:reddit_application/core/comman/post_card.dart';
import 'package:reddit_application/core/utils.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/post/controller/post_controller.dart';

class CommentScreen extends ConsumerStatefulWidget {
  final String postId;

  const CommentScreen({super.key, required this.postId});

  @override
  ConsumerState<CommentScreen> createState() => _CommentScreenState();
}

class _CommentScreenState extends ConsumerState<CommentScreen> {
  late final TextEditingController commentController;

  @override
  void initState() {
    super.initState();
    commentController = TextEditingController();
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  Future<void> addComment() async {
    final text = commentController.text.trim();
    if (text.isEmpty || ref.read(postControllerProvider).isLoading) return;

    await ref
        .read(postControllerProvider.notifier)
        .addComment(text: text, postId: widget.postId);

    if (!mounted) return;

    ref
        .read(postControllerProvider)
        .whenOrNull(
          data: (_) => commentController.clear(),
          error: (error, stackTrace) {
            print(error.toString());
            showSnackBar(context, error.toString());
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting = ref.watch(postControllerProvider).isLoading;
    final comments = ref.watch(fetchPostsCommentsProvider(widget.postId));
    final user = ref
        .watch(userProfileProvider)
        .whenOrNull(data: (user) => user);
    final isGuest = user?.isAuthenticated == false;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(automaticallyImplyLeading: true),
        body: ref
            .watch(getPostByIdProvider(widget.postId))
            .when(
              data: (post) => Column(
                children: [
                  PostCard(post: post),
                  Expanded(
                    child: comments.when(
                      data: (comments) => ListView.builder(
                        itemCount: comments.length,
                        itemBuilder: (context, index) {
                          return CommentCard(comment: comments[index]);
                        },
                      ),
                      error: (error, stackTrace) =>
                          Center(child: ErrorText(text: error.toString())),
                      loading: () => const Center(child: Loader()),
                    ),
                  ),
                  if (!isGuest)
                    TextField(
                      controller: commentController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => addComment(),
                      decoration: InputDecoration(
                        hintText: 'What are your thoughts?',
                        filled: true,
                        border: InputBorder.none,
                        suffixIcon: IconButton(
                          onPressed: isSubmitting ? null : addComment,
                          icon: const Icon(Icons.send),
                        ),
                      ),
                    ),
                ],
              ),
              error: (error, stackTrace) =>
                  Center(child: ErrorText(text: error.toString())),
              loading: () => const Center(child: Loader()),
            ),
      ),
    );
  }
}
