import 'package:firebase_auth/firebase_auth.dart';
import 'package:reddit_application/features/auth/repo/auth_repository.dart';
import 'package:reddit_application/models/user_models.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller.g.dart';

@riverpod
Stream<User?> authStateChange(Ref ref) {
  return ref.watch(authRepositoryProvider).authStateChange;
}

@riverpod
class UserProfile extends _$UserProfile {
  @override
  Future<UserModel?> build() async {
    final userProfile = await ref
        .watch(authStateChangeProvider)
        .whenOrNull(
          data: (user) async {
            if (user == null) return null;
            return await ref
                .read(authControllerProvider.notifier)
                .getUserData(user.uid)
                .first;
          },
        );

    return userProfile;
  }

  void updateUserProfile(UserModel user) {
    state = AsyncValue.data(user);
  }
}

// @riverpod
// Stream<UserModel?> userProfile(Ref ref) {
//   final authState = ref.watch(authStateChangeProvider);
//   return authState.when(
//     data: (user) {
//       if (user == null) return Stream.value(null);
//       return ref.watch(authRepositoryProvider).getUserData(user.uid);
//     },
//     error: (error, stackTrace) => Stream.error(error, stackTrace),
//     loading: () => const Stream.empty(),
//   );
// }

@riverpod
Stream<UserModel> getUserData(Ref ref, String uid) {
  return ref.watch(authControllerProvider.notifier).getUserData(uid);
}

@riverpod
class AuthController extends _$AuthController {
  @override
  Future<void> build() async {
    return;
  }

  AuthRepository get _authRepository => ref.read(authRepositoryProvider);

  Future<void> signInWithGoogle(bool isFromLogin) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final result = await _authRepository.signInWithGoogle(isFromLogin);
      result.fold((failure) => throw failure, (_) {});
    });
  }

  Future<void> signInAsGuest(bool isFromLogin) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final result = await _authRepository.signInAsGuest();
      result.fold((failure) => throw failure, (_) {});
    });
  }

  Future<void> signOut() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final result = await _authRepository.signOut();
      result.fold((failure) => throw failure, (_) {});
    });
  }

  Stream<UserModel> getUserData(String uid) {
    return _authRepository.getUserData(uid);
  }
}
