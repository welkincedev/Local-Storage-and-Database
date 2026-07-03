import 'package:hive_flutter/adapters.dart';
part 'usermodel.g.dart';

@HiveType(typeId: 0) // 0-223
class User extends HiveObject {
  @HiveField(0)
  late String id;
  @HiveField(1)
  late String username;
  @HiveField(2)
  late String email;
  @HiveField(3)
  late String password;
  @HiveField(4)
  late String createdAt;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.password,
    required this.createdAt,
  });

  @override
  String toString() =>
      'User(id: $id,username: $username,email:$email, password:$password,createdAt: $createdAt)';
}
