import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({required super.uid, required super.email});

  factory UserModel.fromJson(Map json) {
    return UserModel(uid: json["uid"], email: json["email"]);
  }
}
