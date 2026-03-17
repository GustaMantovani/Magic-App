import 'package:firebase_auth/firebase_auth.dart';
import 'package:magic/utils/result.dart';

class AuthApiService {
  Stream<User?> authStateChanges() {
    return FirebaseAuth.instance.authStateChanges();
  }

  Future<Result<UserCredential>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return Result.ok(credential);
    } on FirebaseAuthException catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<UserCredential>> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      return Result.ok(credential);
    } on FirebaseAuthException catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<void>> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      return Result.ok(null);
    } on FirebaseAuthException catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<void>> updateUserName(String userName) async {
    try {
      await FirebaseAuth.instance.currentUser!.updateDisplayName(userName);
      return Result.ok(null);
    } on FirebaseAuthException catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<void>> updateUserPhoto(String path) async {
    try {
      await FirebaseAuth.instance.currentUser!.updatePhotoURL(path);
      return Result.ok(null);
    } on FirebaseAuthException catch (e) {
      return Result.error(e);
    }
  }
}
