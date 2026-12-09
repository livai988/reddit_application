// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getUserCommunities)
final getUserCommunitiesProvider = GetUserCommunitiesProvider._();

final class GetUserCommunitiesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Community>>,
          List<Community>,
          Stream<List<Community>>
        >
    with $FutureModifier<List<Community>>, $StreamProvider<List<Community>> {
  GetUserCommunitiesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getUserCommunitiesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getUserCommunitiesHash();

  @$internal
  @override
  $StreamProviderElement<List<Community>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Community>> create(Ref ref) {
    return getUserCommunities(ref);
  }
}

String _$getUserCommunitiesHash() =>
    r'0afc806374cd060ae35c10bef8ca3afe23509b53';

@ProviderFor(getUserCommunityByName)
final getUserCommunityByNameProvider = GetUserCommunityByNameFamily._();

final class GetUserCommunityByNameProvider
    extends
        $FunctionalProvider<AsyncValue<Community>, Community, Stream<Community>>
    with $FutureModifier<Community>, $StreamProvider<Community> {
  GetUserCommunityByNameProvider._({
    required GetUserCommunityByNameFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'getUserCommunityByNameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getUserCommunityByNameHash();

  @override
  String toString() {
    return r'getUserCommunityByNameProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Community> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Community> create(Ref ref) {
    final argument = this.argument as String;
    return getUserCommunityByName(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GetUserCommunityByNameProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getUserCommunityByNameHash() =>
    r'989aae9bcbcc2b81998d0fbe582bf3a0d66e38f3';

final class GetUserCommunityByNameFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Community>, String> {
  GetUserCommunityByNameFamily._()
    : super(
        retry: null,
        name: r'getUserCommunityByNameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetUserCommunityByNameProvider call(String name) =>
      GetUserCommunityByNameProvider._(argument: name, from: this);

  @override
  String toString() => r'getUserCommunityByNameProvider';
}

@ProviderFor(getCommunityPosts)
final getCommunityPostsProvider = GetCommunityPostsFamily._();

final class GetCommunityPostsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PostModel>>,
          List<PostModel>,
          Stream<List<PostModel>>
        >
    with $FutureModifier<List<PostModel>>, $StreamProvider<List<PostModel>> {
  GetCommunityPostsProvider._({
    required GetCommunityPostsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'getCommunityPostsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getCommunityPostsHash();

  @override
  String toString() {
    return r'getCommunityPostsProvider'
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
    return getCommunityPosts(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GetCommunityPostsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getCommunityPostsHash() => r'eeada5752abddb41f7aef75e745645a3a43298c9';

final class GetCommunityPostsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<PostModel>>, String> {
  GetCommunityPostsFamily._()
    : super(
        retry: null,
        name: r'getCommunityPostsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetCommunityPostsProvider call(String communityName) =>
      GetCommunityPostsProvider._(argument: communityName, from: this);

  @override
  String toString() => r'getCommunityPostsProvider';
}

@ProviderFor(searchCommunity)
final searchCommunityProvider = SearchCommunityFamily._();

final class SearchCommunityProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Community>>,
          List<Community>,
          Stream<List<Community>>
        >
    with $FutureModifier<List<Community>>, $StreamProvider<List<Community>> {
  SearchCommunityProvider._({
    required SearchCommunityFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'searchCommunityProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$searchCommunityHash();

  @override
  String toString() {
    return r'searchCommunityProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Community>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Community>> create(Ref ref) {
    final argument = this.argument as String;
    return searchCommunity(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SearchCommunityProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$searchCommunityHash() => r'775b9682ba5c0496812d22c9d700345813faf3d7';

final class SearchCommunityFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Community>>, String> {
  SearchCommunityFamily._()
    : super(
        retry: null,
        name: r'searchCommunityProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SearchCommunityProvider call(String query) =>
      SearchCommunityProvider._(argument: query, from: this);

  @override
  String toString() => r'searchCommunityProvider';
}

@ProviderFor(CommunityController)
final communityControllerProvider = CommunityControllerProvider._();

final class CommunityControllerProvider
    extends $AsyncNotifierProvider<CommunityController, void> {
  CommunityControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityControllerHash();

  @$internal
  @override
  CommunityController create() => CommunityController();
}

String _$communityControllerHash() =>
    r'e71923aab8eab2acd4d58793da2880780bd7d23d';

abstract class _$CommunityController extends $AsyncNotifier<void> {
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
