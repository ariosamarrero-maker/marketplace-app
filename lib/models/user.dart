enum UserRole { owner, client }

class AppUser {
  final String id;
  final String email;
  final String name;
  final UserRole role;
  final String? photoUrl;
  final String? location;
  final DateTime createdAt;

  const AppUser({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.photoUrl,
    this.location,
    required this.createdAt,
  });

  AppUser copyWith({
    String? name,
    String? photoUrl,
    String? location,
  }) {
    return AppUser(
      id: id,
      email: email,
      name: name ?? this.name,
      role: role,
      photoUrl: photoUrl ?? this.photoUrl,
      location: location ?? this.location,
      createdAt: createdAt,
    );
  }
}
