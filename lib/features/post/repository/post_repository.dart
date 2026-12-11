import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:reddit_application/core/constants/firebase_constants.dart';
import 'package:reddit_application/core/failure.dart';
import 'package:reddit_application/core/providers/firebase_provider.dart';
import 'package:reddit_application/core/type_defs.dart';
import 'package:reddit_application/models/community_model.dart';
import 'package:reddit_application/models/comment_model.dart';
import 'package:reddit_application/models/post_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'post_repository.g.dart';

@riverpod
PostRepository postRepository(Ref ref) {
  return PostRepository(firestore: ref.watch(firebaseFirestoreProvider));
}

class PostRepository {
  final FirebaseFirestore _firestore;

  PostRepository({required this._firestore});

  CollectionReference get _posts =>
      _firestore.collection(FirebaseConstants.postsCollection);

  CollectionReference get _comments =>
      _firestore.collection(FirebaseConstants.commentsCollection);

  CollectionReference get _users =>
      _firestore.collection(FirebaseConstants.usersCollection);

  Stream<PostModel> getPostById(String postId) {
    return _posts.doc(postId).snapshots().map((snapshot) {
      final data = snapshot.data() as Map<String, dynamic>?;
      if (!snapshot.exists || data == null) {
        throw StateError('Post $postId does not exist');
      }

      return PostModel.fromJson(data);
    });
  }

  Stream<List<Comment>> fetchPostsComments(String postId) {
    return _comments
        .where('postId', isEqualTo: postId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          final comments = snapshot.docs
              .map(
                (doc) => Comment.fromJson(doc.data() as Map<String, dynamic>),
              )
              .toList();
          return comments;
        });
  }

  FutureVoid addComment(Comment comment) async {
    try {
      await _comments.doc(comment.id).set(comment.toJson());
      return right(null);
    } on FirebaseException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FutureVoid addPost(PostModel post) async {
    try {
      await _posts.doc(post.id).set(post.toJson());
      return right(null);
    } on FirebaseException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FutureVoid deletePost(PostModel post) async {
    try {
      await _posts.doc(post.id).delete();
      return right(null);
    } on FirebaseException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FutureVoid upvote(PostModel post, String uid) async {
    if (post.downVotes.contains(uid)) {
      await _posts.doc(post.id).update({
        'downVotes': FieldValue.arrayRemove([uid]),
      });
    }

    if (post.upVotes.contains(uid)) {
      await _posts.doc(post.id).update({
        'upVotes': FieldValue.arrayRemove([uid]),
      });
      return right(null);
    } else {
      await _posts.doc(post.id).update({
        'upVotes': FieldValue.arrayUnion([uid]),
      });
      return right(null);
    }
  }

  FutureVoid downvote(PostModel post, String uid) async {
    if (post.upVotes.contains(uid)) {
      await _posts.doc(post.id).update({
        'upVotes': FieldValue.arrayRemove([uid]),
      });
    }

    if (post.downVotes.contains(uid)) {
      await _posts.doc(post.id).update({
        'downVotes': FieldValue.arrayRemove([uid]),
      });
      return right(null);
    } else {
      await _posts.doc(post.id).update({
        'downVotes': FieldValue.arrayUnion([uid]),
      });
      return right(null);
    }
  }

  FutureVoid awardPost(PostModel post, String award, String senderId) async {
    try {
      final batch = _firestore.batch();
      batch.update(_posts.doc(post.id), {
        'awards': FieldValue.arrayUnion([award]),
      });
      if (senderId == post.uid) {
        batch.update(_users.doc(post.uid), {
          'awards': FieldValue.arrayUnion([award]),
        });
      } else {
        batch.update(_users.doc(senderId), {
          'awards': FieldValue.arrayRemove([award]),
        });
        batch.update(_users.doc(post.uid), {
          'awards': FieldValue.arrayUnion([award]),
        });
      }
      await batch.commit();
      return right(null);
    } on FirebaseException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Stream<List<PostModel>> fetchUserPosts(List<Community> userCommunities) {
    return _posts
        .where(
          'communityName',
          whereIn: userCommunities.map((community) => community.name).toList(),
        )
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (event) => event.docs
              .map(
                ((e) => PostModel.fromJson(e.data() as Map<String, dynamic>)),
              )
              .toList(),
        );
  }

  Stream<List<PostModel>> fetchGuestPosts() {
    return _posts
        .orderBy('createdAt', descending: true)
        .limit(10)
        .snapshots()
        .map(
          (event) => event.docs
              .map(
                ((e) => PostModel.fromJson(e.data() as Map<String, dynamic>)),
              )
              .toList(),
        );
  }
}
