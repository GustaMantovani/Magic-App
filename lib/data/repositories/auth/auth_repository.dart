import 'package:firebase_auth/firebase_auth.dart';
import 'package:magic/utils/result.dart';

abstract class AuthRepository {
  Stream<User?> authStateChanges();
  Future<Result<UserCredential>> signInWithEmailAndPassword(
    String email,
    String password,
  );
  Future<Result<UserCredential>> createUserWithEmailAndPassword(
    String email,
    String password,
  );
  Future<Result<void>> signOut();
}
