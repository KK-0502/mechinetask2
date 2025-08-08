import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';
import 'package:mechinetask1/View/Register_Screen/register_Screen.dart';

class RegisterButton extends StatelessWidget {
  const RegisterButton({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_)=>RegisterScreen()));
      },
      child: Container(
        width: 350,
        height: 50,
        decoration: BoxDecoration(
          color: Color(0xFF006837),
          borderRadius: BorderRadius.circular(8.52)
        ),
        child: Center(
          child: Text("Register Now",style:textStyle.registerButton,),
        ),
      ),
    );
  }
}