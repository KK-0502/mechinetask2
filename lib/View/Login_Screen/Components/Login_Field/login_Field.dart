import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Login_Screen/Components/Login_Field/login_Button.dart';
import 'package:mechinetask1/View/Login_Screen/Components/Login_Field/login_Email.dart';
import 'package:mechinetask1/View/Login_Screen/Components/Login_Field/login_Password.dart';

class LoginField extends StatelessWidget {
  const LoginField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(22.0),
      child: Column(
        children: [
          LoginEmail(),
          SizedBox(height: 15,),
          LoginPassword(),
          SizedBox(height: 50,),
          LoginButton(),
        ],
      ),
    );
  }
}