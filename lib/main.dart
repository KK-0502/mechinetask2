import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Home_Screen/home_Screen.dart';
import 'package:mechinetask1/View/Login_Screen/login_Screen.dart';
import 'package:mechinetask1/View/Register_Screen/register_Screen.dart';
import 'package:mechinetask1/View/Splash_Screen/splash_Screen.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RegisterScreen(),
    );
  }
}