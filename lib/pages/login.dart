import 'package:flutter/material.dart';
import 'package:todo_app/services/auth/auth_service.dart';
import 'package:todo_app/components/button.dart';
import 'package:todo_app/components/textField.dart';

class LoginPage extends StatelessWidget {
  final onTap;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();

  LoginPage({super.key,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Container(
        padding: EdgeInsets.all(25),
        child: Center(
          child: SingleChildScrollView(
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.message,
                    color: Theme.of(context).colorScheme.primary,
                    size: 80,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Quick ",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 40,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      Text("Message", style: TextStyle(fontSize: 40)),
                    ],
                  ),
                  SizedBox(height: 30),
                  MyTextField(
                    hintText: "Email",
                    controller: _emailController,
                    obscureText: false,
                  ),
                  SizedBox(height: 20),
                  MyTextField(
                    hintText: "Password",
                    controller: _pwController,
                    obscureText: true,
                  ),
                  SizedBox(height: 30,),
                  MyButton(text: 'Login', function: () => login(context),),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: TextStyle(fontSize: 16),
                      ),
                      GestureDetector(
                        onTap: onTap,
                        child: Text(
                          "Register",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40,)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void login(BuildContext context) async {
    final authService = AuthService();

    try {
      await authService.signInWithEmailPassword(_emailController.text, _pwController.text);
    } catch (e) {
      showDialog(context: context, builder: (context) => AlertDialog(title: Text(e.toString()),));
    }
  }
}
