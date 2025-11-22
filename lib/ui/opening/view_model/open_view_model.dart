// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:magic/data/repositories/auth/auth_repository.dart';
import 'package:magic/ui/home/widgets/home_screen.dart';
import 'package:magic/utils/stack_navigator.dart';
import 'package:magic/ui/authentication/widgets/auth_screen.dart';

class OpenViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;
  late final StreamSubscription _authSubscription;

  OpenViewModel(this._authRepository);

  void listenAuthChanges(BuildContext context) {
    _authSubscription = _authRepository.authStateChanges().listen((User? user) {
      if (user == null) {
        push(context, AuthScreen(), replace: false);
      } else {
        push(context, HomeScreen());
      }
    });
  }

  @override
  void dispose() {
    _authSubscription.cancel();
    super.dispose();
  }
}
