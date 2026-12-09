import 'dart:io';

import 'package:reddit_application/core/constants/constants.dart';
import 'package:reddit_application/core/failure.dart';
import 'package:reddit_application/core/providers/storage_repository_provider.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/community/repository/community_repository.dart';
import 'package:reddit_application/models/community_model.dart';
import 'package:reddit_application/models/post_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'community_controller.g.dart';

@riverpod
Stream<List<Community>> getUserCommunities(Ref ref) {
  return ref
      .watch(userProfileProvider)
      .when(
        data: (user) {
          if (user == null) return Stream.value([]);
          return ref
              .watch(communityControllerProvider.notifier)
              .getUserCommunities(user.uid);
        },
        loading: () => const Stream<List<Community>>.empty(),
        error: (error, stackTrace) => Stream.error(error, stackTrace),
      );
}

@riverpod
Stream<Community> getUserCommunityByName(Ref ref, String name) {
  return ref
      .watch(communityControllerProvider.notifier)
      .getUserCommunityByName(name);
}

@riverpod
Stream<List<PostModel>> getCommunityPosts(Ref ref, String communityName) {
  return ref
      .watch(communityControllerProvider.notifier)
      .getCommunityPosts(communityName);
}

@riverpod
Stream<List<Community>> searchCommunity(Ref ref, String query) {
  return ref.watch(communityControllerProvider.notifier).searchCommunity(query);
}

@riverpod
class CommunityController extends _$CommunityController {
  @override
  Future<void> build() async {
    return;
  }

  CommunityRepository get _communityRepository =>
      ref.read(communityRepositoryProvider);

  Future<void> createCommunity(String name) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final uid =
          ref.read(userProfileProvider).whenData((user) => user?.uid).value ??
          '';
      Community community = Community(
        name: name,
        id: name,
        banner: Constants.bannerDefault,
        avatar: Constants.avatarDefault,
        members: [uid],
        mods: [uid],
      );

      final res = await _communityRepository.createCommunity(community);

      res.fold((l) => throw l, (r) => null);
    });
  }

  Future<void> editCommunity(
    File? profileFile,
    File? bannerFile,
    Community community,
  ) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final storageRepository = ref.watch(storageRepositoryProvider);
      if (profileFile != null) {
        final res = await storageRepository.storeFile(
          path: 'Communities/profile',
          id: community.name,
          file: profileFile,
        );

        res.fold(
          (l) {
            throw l;
          },
          (r) {
            return community = community.copyWith(avatar: r);
          },
        );
      }

      if (bannerFile != null) {
        final res = await storageRepository.storeFile(
          path: 'Communities/banner',
          id: community.name,
          file: bannerFile,
        );

        res.fold(
          (l) {
            throw l;
          },
          (r) {
            return community = community.copyWith(banner: r);
          },
        );
      }
      final res = await _communityRepository.editCommunity(community);

      res.fold((l) => throw l, (r) => null);
    });
  }

  Future<void> joinCommunity(Community community) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final uid = ref
          .read(userProfileProvider)
          .whenOrNull(data: (user) => user?.uid);
      if (uid == null) {
        throw Failure('You must be signed in to join a community');
      }

      final isAlreadyJoined = community.members.contains(uid);
      final result = isAlreadyJoined
          ? await _communityRepository.leaveCommunity(community.name, uid)
          : await _communityRepository.joinCommunity(community.name, uid);

      result.fold((failure) => throw failure, (_) {});
    });
  }

  Future<void> addMods(String communityName, List<String> uids) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final res = await _communityRepository.addMods(communityName, uids);

      res.fold((l) => throw l, (r) => null);
    });
  }

  Stream<List<Community>> getUserCommunities(String uid) {
    return _communityRepository.getUserCommunities(uid);
  }

  Stream<Community> getUserCommunityByName(String name) {
    return _communityRepository.getUserCommunityByName(name);
  }

  Stream<List<PostModel>> getCommunityPosts(String communityName) {
    return _communityRepository.getCommunityPosts(communityName);
  }

  Stream<List<Community>> searchCommunity(String query) {
    return _communityRepository.searchCommunity(query);
  }
}
