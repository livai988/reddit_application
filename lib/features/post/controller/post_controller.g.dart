// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getPostById)
final getPostByIdProvider = GetPostByIdFamily._();

final class GetPostByIdProvider
    extends
        $FunctionalProvider<AsyncValue<PostModel>, PostModel, Stream<PostModel>>
    with $FutureModifier<PostModel>, $StreamProvider<PostModel> {
  GetPostByIdProvider._({
    required GetPostByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'getPostByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getPostByIdHash();

  @override
  String toString() {
    return r'getPostByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<PostModel> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<PostModel> create(Ref ref) {
    final argument = this.argument as String;
    return getPostById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GetPostByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getPostByIdHash() => r'9c919315e5677ba17db3272e0142d57161555ff1';

final class GetPostByIdFamily extends $Family
    with $FunctionalFamilyOverride<Stream<PostModel>, String> {
  GetPostByIdFamily._()
    : super(
        retry: null,
        name: r'getPostByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetPostByIdProvider call(String postId) =>
      GetPostByIdProvider._(argument: postId, from: this);

  @override
  String toString() => r'getPostByIdProvider';
}

@ProviderFor(fetchPostsComments)
final fetchPostsCommentsProvider = FetchPostsCommentsFamily._();

final class FetchPostsCommentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Comment>>,
          List<Comment>,
          Stream<List<Comment>>
        >
    with $FutureModifier<List<Comment>>, $StreamProvider<List<Comment>> {
  FetchPostsCommentsProvider._({
    required FetchPostsCommentsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'fetchPostsCommentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fetchPostsCommentsHash();

  @override
  String toString() {
    return r'fetchPostsCommentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Comment>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Comment>> create(Ref ref) {
    final argument = this.argument as String;
    return fetchPostsComments(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchPostsCommentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fetchPostsCommentsHash() =>
    r'ec23fc6273928bb531577bd410c09f46bb0daa32';

final class FetchPostsCommentsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Comment>>, String> {
  FetchPostsCommentsFamily._()
    : super(
        retry: null,
        name: r'fetchPostsCommentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FetchPostsCommentsProvider call(String postId) =>
      FetchPostsCommentsProvider._(argument: postId, from: this);

  @override
  String toString() => r'fetchPostsCommentsProvider';
}

@ProviderFor(userPosts)
final userPostsProvider = UserPostsFamily._();

final class UserPostsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PostModel>>,
          List<PostModel>,
          Stream<List<PostModel>>
        >
    with $FutureModifier<List<PostModel>>, $StreamProvider<List<PostModel>> {
  UserPostsProvider._({
    required UserPostsFamily super.from,
    required List<Community> super.argument,
  }) : super(
         retry: null,
         name: r'userPostsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userPostsHash();

  @override
  String toString() {
    return r'userPostsProvider'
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
    final argument = this.argument as List<Community>;
    return userPosts(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UserPostsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userPostsHash() => r'7719f5d884057d128370897f4d594af701d26ebb';

final class UserPostsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<PostModel>>, List<Community>> {
  UserPostsFamily._()
    : super(
        retry: null,
        name: r'userPostsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserPostsProvider call(List<Community> userCommunities) =>
      UserPostsProvider._(argument: userCommunities, from: this);

  @override
  String toString() => r'userPostsProvider';
}

@ProviderFor(guestPosts)
final guestPostsProvider = GuestPostsProvider._();

final class GuestPostsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PostModel>>,
          List<PostModel>,
          Stream<List<PostModel>>
        >
    with $FutureModifier<List<PostModel>>, $StreamProvider<List<PostModel>> {
  GuestPostsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'guestPostsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$guestPostsHash();

  @$internal
  @override
  $StreamProviderElement<List<PostModel>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PostModel>> create(Ref ref) {
    return guestPosts(ref);
  }
}

String _$guestPostsHash() => r'd45c2ce6106a063b90c849b55dd8e7e0c396a2af';

@ProviderFor(PostController)
final postControllerProvider = PostControllerProvider._();

final class PostControllerProvider
    extends $AsyncNotifierProvider<PostController, void> {
  PostControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'postControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$postControllerHash();

  @$internal
  @override
  PostController create() => PostController();
}

String _$postControllerHash() => r'8db694b1b532574b74e7751cccc0a28be1e2430b';

abstract class _$PostController extends $AsyncNotifier<void> {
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
