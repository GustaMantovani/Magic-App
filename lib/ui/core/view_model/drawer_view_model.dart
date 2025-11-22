import 'package:flutter/material.dart';
import 'package:magic/data/repositories/auth/auth_repository.dart';

class DrawerViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;

  DrawerViewModel(this._authRepository);

  Future<void> logout() async {
    await _authRepository.signOut();
  }
}
