class User {
  final int id;
  String displayName;
  String email;
  final int createdAt;
  int updatedAt;

  User({
    required this.id,
    required this.displayName,
    required this.email,
    required this.createdAt,
    required this.updatedAt,
  });

  User copyWith({
    int? id,
    String? displayName,
    String? email,
    int? createdAt,
    int? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
