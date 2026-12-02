import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text("Wellcome to Home Screen"),
            SizedBox(height: 20,),
            ElevatedButton(
                onPressed: (){
              FirebaseAuth.instance.signOut();
            },
                child: Text("Log Out"),
            ),
          ],
        ),
      ),
    );
  }
}