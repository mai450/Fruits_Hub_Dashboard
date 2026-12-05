import 'dart:convert';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/services/data_base_services.dart';
import '../../../../core/services/firebase_services.dart';
import '../../../../core/services/shared_preference_singleton.dart';
import '../../../../core/utils/backend_endpoint.dart';
import '../../domain/entites/user_entity.dart';
import '../../domain/repos/auth_repo.dart';
import '../models/user_model.dart';

class AuthRepoImple extends AuthRepo {
  final FirebaseServices firebaseServices;
  final DataBaseServices dataBaseServices;

  AuthRepoImple(
      {required this.dataBaseServices, required this.firebaseServices});

  Future<void> deleteUser(User? user) async {
    if (user != null) {
      await firebaseServices.deleteUser();
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    User? user;
    try {
      user = await firebaseServices.signUpWithEmailAndPassword(
          email: email, password: password);
      var userEntity = UserEntity(email: email, uid: user.uid, userName: name);
      await addUserData(
        user: userEntity,
      );
      return right(userEntity);
    } on CustomExecption catch (e) {
      await deleteUser(user);
      return left(ServerFailure(e.message));
    } catch (e) {
      await deleteUser(user);

      log('Error in AuthRepoImple.signUpWithEmailAndPassword : ${e.toString()}');
      return left(ServerFailure('لقد حدث خطأ ما. يرجى المحاولة مرة أخرى.'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword(
      {required String email, required String password}) async {
    try {
      var user = await firebaseServices.signInWithEmailAndPassword(
          email: email, password: password);
      var userEntity = await getUserData(uid: user.uid);
      await saveUserData(user: userEntity);
      return right(userEntity);
    } on CustomExecption catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      log('Error in AuthRepoImple.signInWithEmailAndPassword : ${e.toString()}');
      return left(ServerFailure('لقد حدث خطأ ما. يرجى المحاولة مرة أخرى.'));
    }
  }

  @override
  Future addUserData({required UserEntity user}) async {
    await dataBaseServices.addData(
        path: BackendEndpoint.addUserData,
        data: UserModel.fromEntity(user).toMap(),
        docId: user.uid);
  }

  @override
  Future<UserEntity> getUserData({required String uid}) async {
    var data = await dataBaseServices.getData(
        path: BackendEndpoint.getUserData, docId: uid);
    return UserModel.formJson(data);
  }

  @override
  Future saveUserData({required UserEntity user}) async {
    var jsonData = jsonEncode(UserModel.fromEntity(user).toMap());
    await Pref.setString(BackendEndpoint.kUserData, jsonData);
  }

  @override
  Stream<Either<Failure, List<UserEntity>>> getAllUsers() async* {
    try {
      await for (var data
          in dataBaseServices.streamData(path: BackendEndpoint.getUserData)) {
        List<UserEntity> users = (data as List<dynamic>)
            .map<UserEntity>((e) => UserModel.formJson(e).toEntity())
            .toList();
        yield right(users);
      }
    } catch (e) {
      log('Error in AuthRepoImple.getAllUsers : ${e.toString()}');
      yield left(ServerFailure('لقد حدث خطأ ما. يرجى المحاولة مرة أخرى.'));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await firebaseServices.signOut();
      return right(null);
    } on CustomExecption catch (e) {
      return left(ServerFailure(e.message));
    }
  }
}
