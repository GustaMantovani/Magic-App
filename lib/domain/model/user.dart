import 'package:magic/domain/model/card.dart';

class User {
  final String id;
  final String email;
  final String password;
  final String? displayName;
  final List<Card>? favorites;

  const User({
    required this.id,
    required this.email,
    required this.password,
    this.displayName,
    this.favorites,
  });

  Map<String, dynamic> toUserData() => {'displayName': displayName};
}
