import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class MaleFemale extends StatelessWidget {
  const MaleFemale({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Row(
          children: [
            Text("Male",style: textStyle.maleFemale,),
            SizedBox(width: 10,),
           Container(
            width: 44,
            height: 26,
            decoration: BoxDecoration(border: Border.all()),
           )
          ],
        ),
        Row(
          children: [
            Text("Female",style: textStyle.maleFemale,),
            SizedBox(width: 10,),
           Container(
            width: 44,
            height: 26,
            decoration: BoxDecoration(border: Border.all()),
           )
          ],
        ),
      ],
    );
  }
}