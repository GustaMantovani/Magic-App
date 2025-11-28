import 'package:flutter/material.dart';
import 'navigation_service.dart';

Future push(Widget page, {bool replace = false}) {
  if (replace) {
    return NavigationService.navigatorKey.currentState!.pushReplacement(
      MaterialPageRoute(
        builder: (BuildContext context) {
          return page;
        },
      ),
    );
  }
  return NavigationService.navigatorKey.currentState!.push(
    MaterialPageRoute(
      builder: (BuildContext context) {
        return page;
      },
    ),
  );
}

Future pushAndRemoveUntil(Widget page) {
  return NavigationService.navigatorKey.currentState!.pushAndRemoveUntil(
    MaterialPageRoute(
      builder: (BuildContext context) {
        return page;
      },
    ),
    (route) => false, // Remove all previous routes
  );
}

void pop({String? message}) {
  if (message == null) {
    NavigationService.navigatorKey.currentState!.pop();
  } else {
    NavigationService.navigatorKey.currentState!.pop(message);
  }
}
