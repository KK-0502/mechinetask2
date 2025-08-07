import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart' show TestDecoration;

class LoginTextField extends StatelessWidget {
  const LoginTextField({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration loginTextStyle = TestDecoration();
    return Padding(
      padding: const EdgeInsets.all(22.0),
      child: Text("Login Or Register To Book\nYour Appointments",style: loginTextStyle.loginTextStyle,),
    );
  }
}