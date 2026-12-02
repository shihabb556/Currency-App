import 'package:code_apk/pages/home_screen.dart';
import 'package:code_apk/pages/log_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthChecker extends StatelessWidget {
  const AuthChecker({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        //Loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }

        //Has Data
        if (snapshot.hasData) {
          return HomeScreen();
        }

        //No data
        return LoginPage();
      },
    );
  }
}
