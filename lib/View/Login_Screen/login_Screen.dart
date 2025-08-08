import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Login_Screen/Components/Login_Field/login_Field.dart';
import 'package:mechinetask1/View/Login_Screen/Components/login_Text_Field.dart';
import 'package:mechinetask1/View/Login_Screen/Components/page_Terms_Condition.dart';
import 'package:mechinetask1/View/Login_Screen/Components/top_Banner.dart';

  final userNameController = TextEditingController();
  final passwordController = TextEditingController();
  
class LoginScreen extends StatelessWidget {
  const  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: 
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TopBanner(),
            LoginTextField(),
            LoginField(),
            SizedBox(height: 20,),
            PageTermsCondition()
          ],
        ),
      ),
    );
  }
}