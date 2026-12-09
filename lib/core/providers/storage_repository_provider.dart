import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:fpdart/fpdart.dart';
import 'package:reddit_application/core/failure.dart';
import 'package:reddit_application/core/providers/firebase_provider.dart';
import 'package:reddit_application/core/type_defs.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'storage_repository_provider.g.dart';

@riverpod
StorageRepository storageRepository(Ref ref) {
  final firebaseStorage = ref.watch(firebaseStorageProvider);
  return StorageRepository(firebaseStorage);
}

class StorageRepository {
  final FirebaseStorage _firebaseStorage;
  StorageRepository(this._firebaseStorage);

  FutureEither<String> storeFile({
    required String path,
    required String id,
    required File? file,
  }) async {
    try {
      final ref = _firebaseStorage.ref().child(path).child(id);

      final uploadTask = ref.putFile(file!);

      final snapshot = await uploadTask;

      return right(await snapshot.ref.getDownloadURL());
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }
}
