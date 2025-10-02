import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_project/firebase_functions.dart';
import 'package:todo_project/models/add_user_model.dart';

class MyProvider extends ChangeNotifier {
  AddUserModel? userModel;
  User? firebaseUser;

  MyProvider() {
    firebaseUser = FirebaseAuth.instance.currentUser;
    if (firebaseUser != null) {
      initUser();
    }
  }
  initUser() async {
    userModel = await FireBaseFunction.readUser();
    notifyListeners();
  }
}
