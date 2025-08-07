import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class TreatmentHeading extends StatelessWidget {
  const TreatmentHeading({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Text("Treatments",style: textStyle.treatmentsHeadingStyle,);
  }
}