import 'dart:io';

import 'package:reddit_application/core/enums/enum.dart';
import 'package:reddit_application/core/providers/storage_repository_provider.dart';
import 'package:reddit_application/features/auth/controller/auth_controller.dart';
import 'package:reddit_application/features/user/repository/user_profile_repository.dart';
import 'package:reddit_application/models/post_model.dart';
import 'package:reddit_application/models/user_models.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_profile_controller.g.dart';

@riverpod
Stream<List<PostModel>> getUserPosts(Ref ref, String uid) {
  return ref.watch(userProfileControllerProvider.notifier).getUserPosts(uid);
}

@riverpod
class UserProfileController extends _$UserProfileController {
  @override
  FutureOr<void> build() async {
    return;
  }

  Future<void> editProfile(
    File? profileFile,
    File? bannerFile,
    String name,
  ) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      UserModel user = ref
          .read(userProfileProvider)
          .whenOrNull(data: (user) => user)!;

      user = user.copyWith(name: name);

      final storageRepository = ref.read(storageRepositoryProvider);
      if (profileFile != null) {
        final res = await storageRepository.storeFile(
          path: 'users/profile',
          id: user.uid,
          file: profileFile,
        );

        res.fold(
          (l) {
            throw l;
          },
          (r) {
            return user = user.copyWith(profilePic: r);
          },
        );
      }

      if (bannerFile != null) {
        final res = await storageRepository.storeFile(
          path: 'users/banner',
          id: user.uid,
          file: bannerFile,
        );

        res.fold(
          (l) {
            throw l;
          },
          (r) {
            return user = user.copyWith(banner: r);
          },
        );
      }
      user = user.copyWith(name: name);

      final res = await _userProfileRepository.editUserProfile(user);

      res.fold(
        (l) => throw l,
        (_) => ref.read(userProfileProvider.notifier).updateUserProfile(user),
      );
    });
  }

  UserProfileRepository get _userProfileRepository =>
      ref.read(userProfileRepositoryProvider);

  Stream<List<PostModel>> getUserPosts(String uid) {
    return _userProfileRepository.getUserPosts(uid);
  }

  Future<void> updateUserKarma(UserKarma karma) async {
    UserModel user = ref
        .read(userProfileProvider)
        .whenOrNull(data: (user) => user)!;
    final userProfileNotifier = ref.read(userProfileProvider.notifier);

    user = user.copyWith(karma: user.karma + karma.karma);

    final res = await _userProfileRepository.updateUserKarma(user);
    res.fold(
      (l) => throw l,
      (_) => userProfileNotifier.updateUserProfile(user),
    );
  }
}
