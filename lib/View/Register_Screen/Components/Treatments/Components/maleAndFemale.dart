import 'package:flutter/material.dart';

class Maleandfemale extends StatelessWidget {
  final TextEditingController maleController,femaleController;
  const Maleandfemale({super.key, required this.maleController, required this.femaleController});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Text("Male:"),
            const SizedBox(width: 10),
            SizedBox(
              width: 60,
              height: 40,
              child: TextFormField(
                controller: maleController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "0",
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Female input
        Row(
          children: [
            const Text("Female:"),
            const SizedBox(width: 10),
            SizedBox(
              width: 60,
              height: 40,
              child: TextFormField(
                controller: femaleController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "0",
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
