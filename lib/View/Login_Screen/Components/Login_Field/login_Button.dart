import 'package:flutter/material.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: MediaQuery.of(context).size.height * .0615,
      color: Color(0xFF006837),
      child: Center(child: Text("Login")),
    );
  }
}
