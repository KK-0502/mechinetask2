import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';
import 'package:mechinetask1/View/Home_Screen/home_Screen.dart';
import 'package:mechinetask1/View/Login_Screen/login_Screen.dart';
import 'package:mechinetask1/View_Model/Auth_Provider/auth_Provider.dart';
import 'package:provider/provider.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(
      context,
    ); // Accessing the AuthProvider to call login function and check loading state
    TestDecoration textStyle = TestDecoration(); // Custom text style object
    return GestureDetector(
      onTap: authProvider.isLoading
          ? null
          : () async {
              // Disable tap if already loading
              final currentContext = context;

              // Store context reference before async call to prevent widget deactivation errors
              final success = await authProvider.login(
                userNameController.text,
                passwordController.text,
              );
              // If login is successful, navigate to HomeScreen
              if (success) {
                Navigator.pushReplacement(
                  currentContext,
                  MaterialPageRoute(builder: (_) => HomeScreen()),
                );
                print(success.toString());
              } else {
                ScaffoldMessenger.of(
                  currentContext,
                ).showSnackBar(SnackBar(content: Text("Login have error")));
              }
            },
      child: Container(
        width: 350,
        height: MediaQuery.of(context).size.height * .0615,
        decoration: BoxDecoration(
          color: Color(0xFF006837),
          borderRadius: BorderRadius.circular(8.52),
        ),
        child: Center(
          child: Text("Login", style: textStyle.loginButtonText),
        ), // Custom text style
      ),
    );
  }
}
