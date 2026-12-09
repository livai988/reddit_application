import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:reddit_application/core/constants/firebase_constants.dart';
import 'package:reddit_application/core/failure.dart';
import 'package:reddit_application/core/providers/firebase_provider.dart';
import 'package:reddit_application/core/type_defs.dart';
import 'package:reddit_application/models/post_model.dart';
import 'package:reddit_application/models/user_models.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_profile_repository.g.dart';

@riverpod
UserProfileRepository userProfileRepository(Ref ref) {
  return UserProfileRepository(firestore: ref.watch(firebaseFirestoreProvider));
}

class UserProfileRepository {
  final FirebaseFirestore _firestore;

  UserProfileRepository({required this._firestore});

  Stream<List<PostModel>> getUserPosts(String uid) {
    return _post
        .where('uid', isEqualTo: uid)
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

  FutureEither<void> editUserProfile(UserModel user) async {
    try {
      await _user.doc(user.uid).update(user.toJson());
      return right(null);
    } on FirebaseException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FutureEither<void> updateUserKarma(UserModel user) async {
    try {
      await _user.doc(user.uid).update({'karma': user.karma});
      return right(null);
    } on FirebaseException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  CollectionReference get _user =>
      _firestore.collection(FirebaseConstants.usersCollection);

  CollectionReference get _post =>
      _firestore.collection(FirebaseConstants.postsCollection);
}
