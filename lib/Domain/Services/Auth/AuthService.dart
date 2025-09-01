import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:laa_ttrya/Data/Models/Visitor/visitor.model.dart';
import 'package:laa_ttrya/Data/Repositories/visitor.repo.dart';

import '../../Helpers/SnackBar/snackbar.helper.dart';
import '../Id Generating/id_generating.service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<bool> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String repeatPassword,
    required String fullName,
    required int age,
    required int height,
    required BuildContext context,
  }) async {
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      SnackbarHelper.showTemplated(context,
          content: const Text('Invalid email address'), title: 'Invalid email');
      return false;
    }
    if (password.length < 6) {
      SnackbarHelper.showTemplated(context,
          content: const Text('Password must be at least 6 characters long'),
          title: 'Invalid password');
      return false;
    }
    if (password != repeatPassword) {
      SnackbarHelper.showTemplated(context,
          content: const Text('Password doesn\'t match'),
          title: 'Invalid password');
      return false;
    }
    if (fullName.isEmpty) {
      SnackbarHelper.showTemplated(context,
          content: const Text('Full name cannot be empty'),
          title: 'Invalid name');
      return false;
    }

    if (age <= 0 || age > 150) {
      SnackbarHelper.showTemplated(context,
          content: const Text('Invalid age'), title: 'Invalid age');
      return false;
    }
    if (height <= 100) {
      SnackbarHelper.showTemplated(context,
          content: const Text('Invalid height'), title: 'Invalid height');
      return false;
    }
    try {
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await VisitorRepo().createSingle(
        Visitor(
          id: userCredential.user!.uid,
          email: email,
          fullName: fullName,
          age: age,
          heightInCm: height,
          likedGames: [],
          qrCode: IdGeneratingService.generate(),
        ),
        itemId: userCredential.user!.uid,
      );
      return true;
    } catch (e) {
      rethrow;
    }
  }

  Future<User?> signInWithEmailAndPassword(
      String email, String password, BuildContext context) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        _showSnackbar(context, 'No user found for that email.');
      } else if (e.code == 'wrong-password') {
        _showSnackbar(context, 'Wrong password provided for that user.');
      }
      return null;
    } catch (e) {
      print('Sign in failed: $e');
      return null;
    }
  }

  void _showSnackbar(BuildContext context, String message) {
    final snackBar = SnackBar(content: Text(message));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  Stream<User?> isUserLoggedIn() {
    return _auth.authStateChanges();
  }

  String getCurrentUserId() {
    User? user = _auth.currentUser;
    print("USER: $user");
    if (user != null) {
      return user.uid;
    } else {
      return ''; // Return empty string if no user is signed in
    }
  }

  Future<void> signOut(BuildContext context) async {
    try {
      await _auth.signOut();
    } catch (e) {
      print('Sign out failed: $e');
    }
  }
}
