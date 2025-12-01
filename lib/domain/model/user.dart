import 'package:magic/domain/model/card.dart';

class User {
  late String id;
  late String email;
  late String password;
  String? displayName;
  String? photoUrl;
  List<Card>? favorites;

  static final User _instance = User._internal();

  factory User() {
    return _instance;
  }

  User._internal();

  void initialize({
    required String id,
    required String email,
    required String password,
    String? displayName,
    List<Card>? favorites,
  }) {
    this.id = id;
    this.email = email;
    this.password = password;
    this.displayName = displayName;
    this.favorites = favorites;
  }

  @override
  String toString() =>
      'User(id: $id, email: $email, displayName: $displayName)';

  Map<String, dynamic> toUserData() => {'displayName': displayName};
}
