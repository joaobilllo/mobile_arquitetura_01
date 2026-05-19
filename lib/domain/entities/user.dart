class User {
  const User({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.image,
    required this.token,
  });

  final int id;
  final String username;
  final String firstName;
  final String lastName;
  final String image;
  final String token;

  String get displayName {
    final fullName = '${firstName.trim()} ${lastName.trim()}'.trim();
    return fullName.isEmpty ? username : fullName;
  }
}
