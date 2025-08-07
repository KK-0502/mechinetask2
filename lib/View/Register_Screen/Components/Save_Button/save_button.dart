import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class SaveButton extends StatelessWidget {
  const SaveButton({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Center(
      child: Container(
        width: 350,
        height: 50,
        decoration: BoxDecoration(color: Color(0xFF006837),
        borderRadius: BorderRadius.circular(8.52)
        ),
        child: Center(child: Text("Save",style: textStyle.registerButton,),),
      ),
    );
  }
}