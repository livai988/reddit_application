import 'dart:io';

import 'package:reddit_application/core/enums/enum.dart';
import 'package:reddit_application/core/failure.dart';
import 'package:reddit_application/core/providers/storage_repository_provider.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/post/repository/post_repository.dart';
import 'package:reddit_application/features/user/controller/user_profile_controller.dart';
import 'package:reddit_application/models/community_model.dart';
import 'package:reddit_application/models/comment_model.dart';
import 'package:reddit_application/models/post_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'post_controller.g.dart';

@riverpod
Stream<PostModel> getPostById(Ref ref, String postId) {
  return ref.watch(postControllerProvider.notifier).getPostById(postId);
}

@riverpod
Stream<List<Comment>> fetchPostsComments(Ref ref, String postId) {
  return ref.watch(postControllerProvider.notifier).fetchPostsComments(postId);
}

@riverpod
Stream<List<PostModel>> userPosts(Ref ref, List<Community> userCommunities) {
  return ref
      .watch(postControllerProvider.notifier)
      .fetchUserPosts(userCommunities);
}

@riverpod
Stream<List<PostModel>> guestPosts(Ref ref) {
  return ref.watch(postControllerProvider.notifier).fetchGuestPosts();
}

@riverpod
class PostController extends _$PostController {
  @override
  FutureOr<void> build() {
    return null;
  }

  PostRepository get _postRepository => ref.read(postRepositoryProvider);
  StorageRepository get _storageRepository =>
      ref.read(storageRepositoryProvider);

  Stream<PostModel> getPostById(String postId) {
    return _postRepository.getPostById(postId);
  }

  Stream<List<Comment>> fetchPostsComments(String postId) {
    return _postRepository.fetchPostsComments(postId);
  }

  Future<void> addComment({
    required String text,
    required String postId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final commentText = text.trim();
      if (commentText.isEmpty) {
        throw Failure('Comment cannot be empty');
      }

      final user = ref
          .read(userProfileProvider)
          .whenOrNull(data: (user) => user);
      if (user == null) {
        throw Failure('You must be signed in to comment');
      }

      final comment = Comment(
        id: const Uuid().v1(),
        text: commentText,
        createdAt: DateTime.now(),
        postId: postId,
        username: user.name,
        profilePic: user.profilePic,
      );
      final result = await _postRepository.addComment(comment);
      result.fold((failure) => throw failure, (_) {});
      await ref
          .read(userProfileControllerProvider.notifier)
          .updateUserKarma(UserKarma.comment);
    });
  }

  Future<void> shareTextPost({
    required String title,
    required Community selectedCommunity,
    required String description,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final postId = Uuid().v1();
      final user = ref
          .watch(userProfileProvider)
          .whenOrNull(data: (user) => user)!;

      final post = PostModel(
        id: postId,
        title: title,
        link: null,
        description: description,
        communityName: selectedCommunity.name,
        communityProfilePic: selectedCommunity.avatar,
        upVotes: [],
        downVotes: [],
        commentCount: 0,
        username: user.name,
        uid: user.uid,
        type: 'text',
        createdAt: DateTime.now(),
        awards: [],
      );

      final res = await _postRepository.addPost(post);

      res.fold((l) => throw l, (r) => null);
      await ref
          .read(userProfileControllerProvider.notifier)
          .updateUserKarma(UserKarma.textPost);
    });
  }

  Future<void> shareLinkPost({
    required String title,
    required Community selectedCommunity,
    required String link,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final postId = Uuid().v1();
      final user = ref
          .watch(userProfileProvider)
          .whenOrNull(data: (user) => user)!;

      final post = PostModel(
        id: postId,
        title: title,
        link: link,
        description: null,
        communityName: selectedCommunity.name,
        communityProfilePic: selectedCommunity.avatar,
        upVotes: [],
        downVotes: [],
        commentCount: 0,
        username: user.name,
        uid: user.uid,
        type: 'link',
        createdAt: DateTime.now(),
        awards: [],
      );

      final res = await _postRepository.addPost(post);

      res.fold((l) => throw l, (r) => null);
      await ref
          .read(userProfileControllerProvider.notifier)
          .updateUserKarma(UserKarma.linkPost);
    });
  }

  Future<void> shareImagePost({
    required String title,
    required Community selectedCommunity,
    required File? file,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final postId = Uuid().v1();
      final user = ref
          .watch(userProfileProvider)
          .whenOrNull(data: (user) => user)!;

      final imageRes = await _storageRepository.storeFile(
        path: 'posts:${selectedCommunity.name}',
        id: postId,
        file: file,
      );

      await imageRes.fold((l) => throw l, (r) async {
        final post = PostModel(
          id: postId,
          title: title,
          link: null,
          description: null,
          communityName: selectedCommunity.name,
          communityProfilePic: selectedCommunity.avatar,
          upVotes: [],
          downVotes: [],
          commentCount: 0,
          username: user.name,
          uid: user.uid,
          type: 'image',
          createdAt: DateTime.now(),
          awards: [],
        );

        final res = await _postRepository.addPost(post);

        res.fold((l) => throw l, (r) => null);
        await ref
            .read(userProfileControllerProvider.notifier)
            .updateUserKarma(UserKarma.imagePost);
      });
    });
  }

  Stream<List<PostModel>> fetchUserPosts(List<Community> userCommunities) {
    if (userCommunities.isNotEmpty) {
      return _postRepository.fetchUserPosts(userCommunities);
    }

    return Stream.value([]);
  }

  Stream<List<PostModel>> fetchGuestPosts() {
    return _postRepository.fetchGuestPosts();
  }

  Future<void> deletePost(PostModel post) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final res = await _postRepository.deletePost(post);

      res.fold((l) => throw l, (r) => null);
      await ref
          .read(userProfileControllerProvider.notifier)
          .updateUserKarma(UserKarma.deletePost);
    });
  }

  void upvote(PostModel post) async {
    final user = ref
        .watch(userProfileProvider)
        .whenOrNull(data: (user) => user)!;

    state = await AsyncValue.guard(() async {
      final res = await _postRepository.upvote(post, user.uid);

      res.fold((l) => throw l, (r) => null);
    });
  }

  void downvote(PostModel post) async {
    final user = ref
        .watch(userProfileProvider)
        .whenOrNull(data: (user) => user)!;

    state = await AsyncValue.guard(() async {
      final res = await _postRepository.downvote(post, user.uid);

      res.fold((l) => throw l, (r) => null);
    });
  }

  Future<void> awardPost({
    required PostModel post,
    required String award,
  }) async {
    final keepAliveLink = ref.keepAlive();
    try {
      state = const AsyncValue.loading();
      final result = await AsyncValue.guard(() async {
        final user = ref
            .read(userProfileProvider)
            .whenOrNull(data: (user) => user);
        if (user == null) {
          throw Failure('You must be signed in to give an award');
        }
        if (!user.awards.contains(award)) {
          throw Failure('You do not have this award');
        }

        final res = await _postRepository.awardPost(post, award, user.uid);
        res.fold((failure) => throw failure, (_) {});
        if (!ref.mounted) return;

        if (user.uid != post.uid) {
          ref
              .read(userProfileProvider.notifier)
              .updateUserProfile(
                user.copyWith(
                  awards: user.awards
                      .where((userAward) => userAward != award)
                      .toList(),
                ),
              );
        }

        await ref
            .read(userProfileControllerProvider.notifier)
            .updateUserKarma(UserKarma.awardPost);
      });
      if (ref.mounted) state = result;
    } finally {
      keepAliveLink.close();
    }
  }
}
