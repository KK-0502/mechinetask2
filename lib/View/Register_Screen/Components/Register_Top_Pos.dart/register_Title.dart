import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class RegisterTitle extends StatelessWidget {
  const RegisterTitle({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Text("Register",style: textStyle.registerHeading,),
    );
  }
}