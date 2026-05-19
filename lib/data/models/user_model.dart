import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.username,
    required super.firstName,
    required super.lastName,
    required super.image,
    required super.token,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: (map['id'] as num).toInt(),
      username: (map['username'] as String).trim(),
      firstName: (map['firstName'] as String?)?.trim() ?? '',
      lastName: (map['lastName'] as String?)?.trim() ?? '',
      image: (map['image'] as String?)?.trim() ?? '',
      token: (map['accessToken'] as String?)?.trim() ??
          (map['token'] as String?)?.trim() ??
          '',
    );
  }
}
