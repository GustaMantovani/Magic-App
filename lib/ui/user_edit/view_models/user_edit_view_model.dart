import 'package:flutter/material.dart';
import 'package:magic/data/repositories/user/user_repository.dart';
import 'package:magic/utils/result.dart';

class UserEditViewModel extends ChangeNotifier {
  final UserRepository _repository;

  UserEditViewModel(this._repository);

  Exception? error;
  bool runningName = false;
  bool runningPhoto = false;

  Future<void> updateUserName(String userName) async {
    runningName = true;
    notifyListeners();

    final result = await _repository.updateUserName(userName);

    switch (result) {
      case Ok<void>():
        break;
      case Error<void>():
        error = result.error;
    }

    runningName = false;
    notifyListeners();
  }

  Future<void> updateUserPhoto(String path) async {
    runningPhoto = true;
    notifyListeners();

    final result = await _repository.updateUserPhoto(path);

    switch (result) {
      case Ok<void>():
        break;
      case Error<void>():
        error = result.error;
    }

    runningPhoto = false;
    notifyListeners();
  }
}
