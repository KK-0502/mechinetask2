import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class TypeTreatment extends StatelessWidget {
  const TypeTreatment({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Text("Couple Coumbo Pakcage",maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style:textStyle.typeTreatmentStyle,
        );
  }
}