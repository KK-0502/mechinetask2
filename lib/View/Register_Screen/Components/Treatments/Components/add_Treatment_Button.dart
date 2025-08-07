import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class AddTreatmentButton extends StatelessWidget {
  const AddTreatmentButton({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Container(
      width: 350,
      height: 50,
      decoration: BoxDecoration(
        color: Color(0xFF389A48),
        borderRadius: BorderRadius.circular(8.53)
      ),
      child: Center(
        child: Text("+ Add Treatments",style: textStyle.addTreamentStyle,),
      ),
    );
  }
}