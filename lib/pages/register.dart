import 'package:flutter/material.dart';
import 'package:todo_app/services/auth/auth_service.dart';
import 'package:todo_app/components/button.dart';
import 'package:todo_app/components/textField.dart';

class RegisterPage extends StatelessWidget {
  final onTap;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
  final TextEditingController _confirmPwController = TextEditingController();

  RegisterPage({super.key, required this.onTap});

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
                  SizedBox(height: 20),
                  MyTextField(
                    hintText: "Confirm Password",
                    controller: _confirmPwController,
                    obscureText: true,
                  ),
                  SizedBox(height: 30),
                  MyButton(text: 'Register', function: () =>  register(context)),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account? ",
                        style: TextStyle(fontSize: 16),
                      ),
                      GestureDetector(
                        onTap: onTap,
                        child: Text(
                          "Login",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void register(BuildContext context) async {
    final _auth = AuthService();

    if (_pwController.text == _confirmPwController.text) {
      try {
        await _auth.signUpWithEmailPassword(
          _emailController.text,
          _pwController.text,
        );
      } catch (e) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(title: Text(e.toString())),
        );
      }
    } else {
      showDialog(
          context: context,
          builder: (context) => AlertDialog(title: Text("Confirm Password Doesn't Match")),
        );
    }
  }
}
