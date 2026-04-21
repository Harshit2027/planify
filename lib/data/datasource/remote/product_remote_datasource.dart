import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:planify/firebase_options.dart';

class FirebaseHelper {
  static FirebaseHelper helper = FirebaseHelper._();

  FirebaseHelper._();

  Future<void> initializeApp() async {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  }
}
