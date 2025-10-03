import 'package:flutter/material.dart';
import 'package:todo_app/pages/login.dart';
import 'package:todo_app/pages/register.dart';

class LoginOrRegister extends StatefulWidget {
  const LoginOrRegister({super.key});

  @override
  State<LoginOrRegister> createState() => _LoginOrRegisterState();
}

class _LoginOrRegisterState extends State<LoginOrRegister> {
  void togglePages() {
    setState(() {
      hasAnAccount = !hasAnAccount;
    });
  }

  bool hasAnAccount = true;

  @override
  Widget build(BuildContext context) {
    if (hasAnAccount) {
      return LoginPage(onTap: togglePages);
    } else {
      return RegisterPage(onTap: togglePages);
    }
  }
}
