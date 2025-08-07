import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Treatments/Components/add_Treatment_Button.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Treatments/Components/treatment_Box.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Treatments/Components/treatment_Heading.dart';

class Treatments extends StatelessWidget {
  const Treatments({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         TreatmentHeading(),
         TreatmentBox(),
         SizedBox(height: 10,),
         AddTreatmentButton(),
        ],
      ),
    );
}
}