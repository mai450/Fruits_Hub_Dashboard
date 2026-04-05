import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entites/user_entity.dart';

class UserModel extends UserEntity {
  UserModel(
      {required super.email,
      required super.uid,
      required super.userName,
      super.phoneNumber});

  factory UserModel.fromFirebaseUser(User user) {
    return UserModel(
        email: user.email ?? '',
        uid: user.uid,
        userName: user.displayName ?? '');
  }

  factory UserModel.formJson(Map<String, dynamic> json) => UserModel(
      email: json['email'],
      uid: json['uid'],
      userName: json['userName'],
      phoneNumber: json['phoneNumber']);

  factory UserModel.fromEntity(UserEntity user) => UserModel(
      email: user.email,
      uid: user.uid,
      userName: user.userName,
      phoneNumber: user.phoneNumber);

  toEntity() => UserEntity(
        email: email,
        uid: uid,
        userName: userName,
        phoneNumber: phoneNumber,
      );

  toMap() {
    return {
      'email': email,
      'uid': uid,
      'userName': userName,
      'phoneNumber': phoneNumber
    };
  }
}
