// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getUserPosts)
final getUserPostsProvider = GetUserPostsFamily._();

final class GetUserPostsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PostModel>>,
          List<PostModel>,
          Stream<List<PostModel>>
        >
    with $FutureModifier<List<PostModel>>, $StreamProvider<List<PostModel>> {
  GetUserPostsProvider._({
    required GetUserPostsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'getUserPostsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getUserPostsHash();

  @override
  String toString() {
    return r'getUserPostsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<PostModel>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PostModel>> create(Ref ref) {
    final argument = this.argument as String;
    return getUserPosts(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GetUserPostsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getUserPostsHash() => r'1c4a764df3b3d1d1ffc5162e042810f41529669e';

final class GetUserPostsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<PostModel>>, String> {
  GetUserPostsFamily._()
    : super(
        retry: null,
        name: r'getUserPostsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetUserPostsProvider call(String uid) =>
      GetUserPostsProvider._(argument: uid, from: this);

  @override
  String toString() => r'getUserPostsProvider';
}

@ProviderFor(UserProfileController)
final userProfileControllerProvider = UserProfileControllerProvider._();

final class UserProfileControllerProvider
    extends $AsyncNotifierProvider<UserProfileController, void> {
  UserProfileControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userProfileControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userProfileControllerHash();

  @$internal
  @override
  UserProfileController create() => UserProfileController();
}

String _$userProfileControllerHash() =>
    r'0078d7e4b22f287eb7ef37dafcfaa08a386ec992';

abstract class _$UserProfileController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
