import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';
import 'package:mechinetask1/View/Login_Screen/login_Screen.dart';

class LoginPassword extends StatelessWidget {
  const LoginPassword({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Password",style: textStyle.loginTextFormStyle,),
        SizedBox(height: 5,),
        Container(
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 241, 239, 239),
            borderRadius: BorderRadius.circular(8.53),
          ),
          child: TextFormField(
            controller: passwordController,
            decoration: InputDecoration(
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
          ),
        ),
      ],
    );
  }
}