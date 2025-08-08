import 'package:flutter/material.dart';
import 'male_female.dart';
import 'type_treatment.dart';

class TreatmentBox extends StatelessWidget {
  final TextEditingController treatmentController;
  const TreatmentBox({super.key, required this.treatmentController});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(8.52),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          TypeTreatment(),
        ],
      ),
    );
  }
}
