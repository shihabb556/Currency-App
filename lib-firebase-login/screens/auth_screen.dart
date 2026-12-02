// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_auth_app/screens/page/home_screen.dart';
// import 'package:firebase_auth_app/screens/page/log_in.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
//
// class AuthScreen extends StatelessWidget {
//   const new({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder(
//         stream: FirebaseAuth.instance.authStateChanges(),
//         builder: (context, snapshot){
//           if(snapshot.connectionState == ConnectionState.waiting){
//             return CircularProgressIndicator();
//           }
//           if(snapshot.hasData){
//             return HomeScreen();
//           }
//           return LogIn();
//         });
//   }
// }