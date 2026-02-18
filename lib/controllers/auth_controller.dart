import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AuthController extends GetxController {
  static AuthController instance = Get.find();

  late Rx<User?> _user;
  FirebaseAuth auth = FirebaseAuth.instance;

  @override
  void onReady() {
    super.onReady();
    _user = Rx<User?>(auth.currentUser);
    _user.bindStream(auth.userChanges());
    ever(_user, _initialScreen);
    // Force initial check
    _initialScreen(auth.currentUser);
  }

  void _initialScreen(User? user) {
    if (user == null) {
      Get.offAllNamed('/login');
    } else {
      Get.offAllNamed('/navigation');
    }
  }

  void register(String email, password) async {
    try {
      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Navigate to login after successful signup
      Get.offNamed('/login');
      Get.snackbar(
        "Success",
        "Account created successfully. Please login with your credentials.",
        backgroundColor: Colors.green,
        snackPosition: SnackPosition.BOTTOM,
        titleText: const Text(
          "Account Created",
          style: TextStyle(color: Colors.white),
        ),
        messageText: const Text(
          "Please login with your new credentials",
          style: TextStyle(color: Colors.white),
        ),
      );
    } catch (e) {
      Get.snackbar(
        "About User",
        "User message",
        backgroundColor: Colors.redAccent,
        snackPosition: SnackPosition.BOTTOM,
        titleText: const Text(
          "Account creation failed",
          style: TextStyle(color: Colors.white),
        ),
        messageText: Text(
          e.toString(),
          style: const TextStyle(color: Colors.white),
        ),
      );
    }
  }

  void login(String email, password) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      // Navigation to home will be handled automatically by _initialScreen
      // when user state changes
      Get.snackbar(
        "Success",
        "Logged in successfully",
        backgroundColor: Colors.green,
        snackPosition: SnackPosition.BOTTOM,
        titleText: const Text(
          "Login Successful",
          style: TextStyle(color: Colors.white),
        ),
        messageText: const Text(
          "Welcome back!",
          style: TextStyle(color: Colors.white),
        ),
      );
    } catch (e) {
      Get.snackbar(
        "About Login",
        "Login message",
        backgroundColor: Colors.redAccent,
        snackPosition: SnackPosition.BOTTOM,
        titleText: const Text(
          "Login failed",
          style: TextStyle(color: Colors.white),
        ),
        messageText: Text(
          e.toString(),
          style: const TextStyle(color: Colors.white),
        ),
      );
    }
  }

  void logout() async {
    await auth.signOut();
  }
}
