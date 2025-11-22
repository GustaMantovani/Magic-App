import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:magic/data/repositories/auth/auth_repository.dart';
import 'package:magic/utils/result.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;

  bool isRunning = false;
  Exception? error;
  String errorMessage = "";

  AuthViewModel(this._authRepository);

  Future<void> login(String email, String password) async {
    isRunning = true;
    notifyListeners();

    final result = await _authRepository.signInWithEmailAndPassword(
      email,
      password,
    );

    switch (result) {
      case Ok(value: final _):
        isRunning = false;
        notifyListeners();
      case Error(error: final err):
        error = err;

        if (err.runtimeType == FirebaseAuthException) {
          var firebaseError = err as FirebaseAuthException;
          if (firebaseError.code == "invalid-credential" ||
              firebaseError.code == "invalid-email") {
            errorMessage = "Email and/or password invalid";
          } else {
            errorMessage = "Error in login, try again later";
          }
        }
        isRunning = false;
        notifyListeners();
    }
  }

  Future<void> register(String email, String password) async {
    final result = await _authRepository.createUserWithEmailAndPassword(
      email,
      password,
    );
    switch (result) {
      case Ok(value: final _):
        isRunning = false;
        notifyListeners();
      case Error(error: final err):
        error = err;

        if (err.runtimeType == FirebaseAuthException) {
          var firebaseError = err as FirebaseAuthException;
          print(err.code);
          if (firebaseError.code == "email-already-in-use") {
            errorMessage = "Email already registered";
          } else {
            errorMessage = "Error during user creation, try again later";
          }
        }

        isRunning = false;
        notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authRepository.signOut();
  }

  void clearError() {
    error = null;
    errorMessage = "";
    notifyListeners();
  }
}
