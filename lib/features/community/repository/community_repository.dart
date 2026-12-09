import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:reddit_application/core/constants/firebase_constants.dart';
import 'package:reddit_application/core/failure.dart';
import 'package:reddit_application/core/providers/firebase_provider.dart';
import 'package:reddit_application/core/type_defs.dart';
import 'package:reddit_application/models/community_model.dart';
import 'package:reddit_application/models/post_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'community_repository.g.dart';

@riverpod
CommunityRepository communityRepository(Ref ref) {
  return CommunityRepository(firestore: ref.watch(firebaseFirestoreProvider));
}

class CommunityRepository {
  final FirebaseFirestore _firestore;

  CommunityRepository({required this._firestore});

  Stream<List<PostModel>> getCommunityPosts(String communityName) {
    return _posts
        .where('communityName', isEqualTo: communityName)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => PostModel.fromJson(doc.data() as Map<String, dynamic>),
              )
              .toList(),
        );
  }

  FutureVoid createCommunity(Community community) async {
    try {
      final communityDoc = await _communities.doc(community.name).get();

      if (communityDoc.exists) {
        return left(Failure('Community with the same name already exists'));
      }

      await _communities.doc(community.name).set(community.toJson());
      return right(null);
    } on FirebaseException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Stream<List<Community>> getUserCommunities(String uid) {
    return _communities.where('members', arrayContains: uid).snapshots().map((
      event,
    ) {
      List<Community> communities = [];
      for (var doc in event.docs) {
        communities.add(Community.fromJson(doc.data() as Map<String, dynamic>));
      }
      return communities;
    });
  }

  Stream<Community> getUserCommunityByName(String name) {
    return _communities
        .doc(name)
        .snapshots()
        .map(
          ((event) => Community.fromJson(event.data() as Map<String, dynamic>)),
        );
  }

  FutureEither<void> editCommunity(Community community) async {
    try {
      return right(_communities.doc(community.name).update(community.toJson()));
    } on FirebaseException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Stream<List<Community>> searchCommunity(String query) {
    return _communities
        .where(
          'name',
          isGreaterThanOrEqualTo: query.isEmpty ? 0 : query,
          isLessThan: query.isEmpty
              ? null
              : query.substring(0, query.length - 1) +
                    String.fromCharCode(query.codeUnitAt(query.length - 1) + 1),
        )
        .snapshots()
        .map((event) {
          List<Community> communites = [];
          for (var doc in event.docs) {
            communites.add(
              Community.fromJson(doc.data() as Map<String, dynamic>),
            );
          }
          return communites;
        });
  }

  FutureVoid joinCommunity(String communityName, String uid) async {
    try {
      await _communities.doc(communityName).update({
        'members': FieldValue.arrayUnion([uid]),
      });
      return right(null);
    } on FirebaseException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FutureVoid leaveCommunity(String communityName, String uid) async {
    try {
      await _communities.doc(communityName).update({
        'members': FieldValue.arrayRemove([uid]),
      });
      return right(null);
    } on FirebaseException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FutureVoid addMods(String communityName, List<String> uids) async {
    try {
      await _communities.doc(communityName).update({'mods': uids});
      return right(null);
    } on FirebaseException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  CollectionReference get _communities =>
      _firestore.collection(FirebaseConstants.communitiesCollection);

  CollectionReference get _posts =>
      _firestore.collection(FirebaseConstants.postsCollection);
}
