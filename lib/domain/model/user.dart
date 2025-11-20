class User {
  final String id;
  final String email;
  final String? displayName;

  const User({required this.id, required this.email, this.displayName});

  @override
  String toString() =>
      'User(id: $id, email: $email, displayName: $displayName)';
}
