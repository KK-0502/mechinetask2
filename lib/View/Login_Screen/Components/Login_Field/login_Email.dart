import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class LoginEmail extends StatelessWidget {
  const LoginEmail({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Email",style: textStyle.loginTextFormStyle,),
        SizedBox(height: 5,),
        Container(
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 241, 239, 239),
            borderRadius: BorderRadius.circular(8.53),
          ),
          child: TextFormField(
            decoration: InputDecoration(
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
          ),
        ),
      ],
    );
  }
}
