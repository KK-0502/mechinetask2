import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class NamePatient extends StatelessWidget {
  final int index;
  final String pName;
  const NamePatient({super.key, required this.index, required this.pName});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Text("$index.",style: textStyle.patientStyle,),
          Text(pName,style: textStyle.patientStyle,),
        ],
      ),
    );
  }
}