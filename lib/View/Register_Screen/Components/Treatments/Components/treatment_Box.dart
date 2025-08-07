import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Treatments/Components/male_Female.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Treatments/Components/type_treatment.dart';

class TreatmentBox extends StatelessWidget {
  const TreatmentBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 84,
      decoration: BoxDecoration(
        color: Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(8.52),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TypeTreatment(),
          MaleFemale(),
        ],
      ),
    );
  }
}