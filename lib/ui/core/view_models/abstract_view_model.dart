import 'package:flutter/material.dart';
import 'package:magic/utils/result.dart';

abstract class ViewModel<T> extends ChangeNotifier {
  T? modelEntity;
  String? errorMessage;
  bool isLoading = false;

  @protected
  Future<void> repositoryLoad({
    bool forcedUpdate = false,
    required Future<Result<T>> Function() repositoryCall,
  }) async {
    if (isLoading) return;
    if (modelEntity != null && !forcedUpdate) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final result = await repositoryCall();

    switch (result) {
      case Ok<T> success:
        modelEntity = success.value;
      case Error<T> error:
        errorMessage = error.error.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}
