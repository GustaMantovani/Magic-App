class User {
  final String id;
  final String email;
  final String password;
  final String? displayName;

  const User({
    required this.id,
    required this.email,
    required this.password,
    this.displayName,
  });

  @override
  String toString() =>
      'User(id: $id, email: $email, displayName: $displayName)';

  Map<String, dynamic> toUserData() => {'displayName': displayName};
}
