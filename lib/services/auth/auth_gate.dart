import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/services/auth/loginOrRegister.dart';
import 'package:todo_app/pages/home.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(), builder: (context , snapshot){
        if (snapshot.hasData) {
          return HomePage();
        }else{
          return const LoginOrRegister();
        }
      }),
    );
  }
}