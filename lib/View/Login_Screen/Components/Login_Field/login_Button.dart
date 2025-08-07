import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Container(
      width: 350,
      height: MediaQuery.of(context).size.height * .0615,
      decoration: BoxDecoration(
        color: Color(0xFF006837),
        borderRadius: BorderRadius.circular(8.52)
      ),
      child: Center(child: Text("Login",style: textStyle.loginButtonText,)),
    );
  }
}
