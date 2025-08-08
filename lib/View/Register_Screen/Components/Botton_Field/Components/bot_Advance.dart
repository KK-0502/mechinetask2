import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class BotAdvance extends StatelessWidget {
  final TextEditingController advanceController;
  const BotAdvance({super.key, required this.advanceController});

  @override
  Widget build(BuildContext context) {
   TestDecoration textStyle = TestDecoration();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Advance Amount",style: textStyle.loginTextFormStyle,),
        SizedBox(height: 5,),
        Container(
          decoration: BoxDecoration(
            color: Color.fromARGB(169, 231, 230, 230),
            borderRadius: BorderRadius.circular(8.53),
          ),
          child: TextFormField(
            controller: advanceController,
            decoration: InputDecoration(
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
          ),
        ),
      ],
    );
  }
}