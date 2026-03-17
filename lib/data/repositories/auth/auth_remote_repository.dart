import 'package:firebase_auth/firebase_auth.dart';
import 'package:magic/data/repositories/auth/auth_repository.dart';
import 'package:magic/data/services/auth_api_service.dart';
import 'package:magic/data/services/firestores_storage_service.dart';
import 'package:magic/utils/result.dart';
import 'package:magic/domain/models/user.dart' as user;

class AuthRemoteRepository implements AuthRepository {
  final AuthApiService _authApiService;
  final FirestoresStorageService _firestoresStorageService;

  AuthRemoteRepository(this._authApiService, this._firestoresStorageService);

  @override
  Stream<User?> authStateChanges() {
    return _authApiService.authStateChanges();
  }

  @override
  Future<Result<void>> signUpUser(
    String userName,
    String email,
    String password,
  ) async {
    var result = await _authApiService.createUserWithEmailAndPassword(
      email,
      password,
    );
    switch (result) {
      case Error():
        return result;
      case Ok<UserCredential>():
    }

    var r = await _firestoresStorageService.saveUserName(userName);
    user.User().displayName = userName;
    return r;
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
