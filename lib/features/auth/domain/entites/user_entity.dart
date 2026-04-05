class UserEntity {
  final String email;
  final String uid;
  final String userName;
  final String? phoneNumber;

  UserEntity({
    required this.email,
    required this.uid,
    required this.userName,
    this.phoneNumber,
  });
}
