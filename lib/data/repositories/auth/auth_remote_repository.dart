import 'package:firebase_auth/firebase_auth.dart';
import 'package:magic/data/repositories/auth/auth_repository.dart';
import 'package:magic/data/services/auth_api_service.dart';
import 'package:magic/utils/result.dart';

class AuthRemoteRepository implements AuthRepository {
  final AuthApiService _authApiService;

  AuthRemoteRepository(this._authApiService);

  @override
  Stream<User?> authStateChanges() {
    return _authApiService.authStateChanges();
  }

  @override
  Future<Result<UserCredential>> createUserWithEmailAndPassword(
    String email,
    String password,
  ) {
    return _authApiService.createUserWithEmailAndPassword(email, password);
  }

  @override
  Future<Result<UserCredential>> signInWithEmailAndPassword(
    String email,
    String password,
  ) {
    return _authApiService.signInWithEmailAndPassword(email, password);
  }

  @override
  Future<Result<void>> signOut() {
    return _authApiService.signOut();
  }
}
