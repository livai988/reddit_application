import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:reddit_application/core/constants/constants.dart';
import 'package:reddit_application/core/constants/firebase_constants.dart';
import 'package:reddit_application/core/failure.dart';
import 'package:reddit_application/core/providers/firebase_provider.dart';
import 'package:reddit_application/core/type_defs.dart';
import 'package:reddit_application/models/user_models.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_repository.g.dart';

@riverpod
AuthRepository authRepository(Ref ref) {
  final firestore = ref.read(firebaseFirestoreProvider);
  final auth = ref.read(firebaseAuthProvider);
  final googleSignIn = ref.read(googleSignInProvider);
  return AuthRepository(
    firestore: firestore,
    auth: auth,
    googleSignIn: googleSignIn,
  );
}

class AuthRepository {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  AuthRepository({
    required this._firestore,
    required this._auth,
    required this._googleSignIn,
  });

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection(FirebaseConstants.usersCollection);

  FutureEither<UserModel> signInWithGoogle(bool isFromLogin) async {
    try {
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
      final googleAuth = googleUser.authentication;
      final idToken = googleAuth.idToken;
      if (idToken == null) {
        return left(Failure('Google sign-in did not provide an ID token.'));
      }

      final credential = GoogleAuthProvider.credential(idToken: idToken);

      UserCredential userCredential;
      if (isFromLogin) {
        userCredential = await _auth.signInWithCredential(credential);
      } else {
        userCredential = await _auth.currentUser!.linkWithCredential(
          credential,
        );
      }

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        return left(Failure('Firebase did not return an authenticated user.'));
      }

      UserModel userModel;
      if (userCredential.additionalUserInfo?.isNewUser ?? false) {
        userModel = UserModel(
          name: firebaseUser.displayName ?? '',
          profilePic: firebaseUser.photoURL ?? Constants.avatarDefault,
          banner: Constants.bannerDefault,
          uid: firebaseUser.uid,
          isAuthenticated: true,
          karma: 0,
          awards: [
            'awesomeAns',
            'gold',
            'platinum',
            'helpful',
            'plusone',
            'rocket',
            'thankyou',
            'til',
          ],
        );

        await _users.doc(firebaseUser.uid).set(userModel.toJson());
      } else {
        userModel = await getUserData(firebaseUser.uid).first;
      }
      return right(userModel);
    } on FirebaseException catch (e) {
      return left(Failure(e.message ?? e.code));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FutureEither<UserModel> signInAsGuest() async {
    try {
      final userCredential = await _auth.signInAnonymously();

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        return left(Failure('Firebase did not return an authenticated user.'));
      }

      UserModel userModel;
      userModel = UserModel(
        name: 'Guest',
        profilePic: Constants.avatarDefault,
        banner: Constants.bannerDefault,
        uid: firebaseUser.uid,
        isAuthenticated: false,
        karma: 0,
        awards: [],
      );

      await _users.doc(firebaseUser.uid).set(userModel.toJson());
      return right(userModel);
    } on FirebaseException catch (e) {
      return left(Failure(e.message ?? e.code));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FutureEither<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      return right(null);
    } on FirebaseException catch (e) {
      return left(Failure(e.message ?? e.code));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Stream<User?> get authStateChange => _auth.authStateChanges();

  Stream<UserModel> getUserData(String uid) {
    return _users.doc(uid).snapshots().map((snapshot) {
      final data = snapshot.data();
      if (!snapshot.exists || data == null) {
        throw StateError('No user profile found for uid "$uid".');
      }
      return UserModel.fromJson(data);
    });
  }
}
