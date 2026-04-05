import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

import '../errors/exceptions.dart';

class FirebaseServices {
  Future deleteUser() async {
    await FirebaseAuth.instance.currentUser!.delete();
  }

  static Future isLoggedIn() async {
    return FirebaseAuth.instance.currentUser != null;
  }

  Future<User> signUpWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      log('user : ${credential.user}');

      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log('Error in FirebaseServices.signUpWithEmailAndPassword : ${e.toString()} ${e.code}');
      if (e.code == 'weak-password') {
        throw CustomExecption(message: 'الكلمة السرية ضعيفة جدا');
      } else if (e.code == 'email-already-in-use') {
        throw CustomExecption(
            message: 'لقد تم استخدام هذا البريد الإلكتروني بالفعل.');
      } else {
        throw CustomExecption(
            message: 'لقد حدث خطأ ما. يرجى المحاولة مرة أخرى.');
      }
    } catch (e) {
      log('Error in FirebaseServices.signUpWithEmailAndPassword : ${e.toString()}');

      throw CustomExecption(message: 'حدث خطأ: $e');
    }
  }

  Future<User> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log('Error in FirebaseServices.signInWithEmailAndPassword : ${e.toString()} ${e.code}');
      if (e.code == 'user-not-found') {
        throw CustomExecption(
            message:
                'لم يتم العثور على مستخدم بهذا البريد الإلكتروني. يرجى التحقق من البريد الإلكتروني والمحاولة مرة أخرى.');
      } else if (e.code == 'wrong-password') {
        throw CustomExecption(
            message:
                'كلمة السر او البريد الإلكتروني غير صحيح. يرجى التحقق والمحاولة مرة أخرى.');
      } else {
        throw CustomExecption(
            message: 'لقد حدث خطأ ما. يرجى المحاولة مرة أخرى.');
      }
    } catch (e) {
      log('Error in FirebaseServices.signInWithEmailAndPassword : ${e.toString()}');
      throw CustomExecption(
          message: 'لقد حدث خطأ ما. يرجى المحاولة مرة أخرى.');
    }
  }

  Future<void> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
    } on FirebaseAuthException catch (e) {
      log('Error in FirebaseServices.signOut : ${e.toString()}');
      throw CustomExecption(
          message: 'لقد حدث خطأ ما. يرجى المحاولة مرة أخرى.');
    }
  }
}
