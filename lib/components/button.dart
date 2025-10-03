import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final function;
  final String text;
  const MyButton({super.key, required this.text,required this.function});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: function,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).colorScheme.primary,
        ),
        height: 55,
        width: 400,
        child: Center(
          child: Text(text, style: TextStyle(color: Colors.white, fontSize: 22 , fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
