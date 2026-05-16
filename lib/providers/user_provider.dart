import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hala_chat/model/my_user.dart';

import '../database/databaseUtils.dart';

class UserProvider extends ChangeNotifier {
  MyUser? user;
  User? firebaseUser;

  UserProvider() {
    firebaseUser = FirebaseAuth.instance.currentUser;
    initUser();
  }

  Future<void> initUser() async {
    if (firebaseUser != null) {
      user = await Databaseutils.readUserFromFireStore(firebaseUser!.uid);
      notifyListeners();
    }
  }

}