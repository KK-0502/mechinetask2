import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';
import 'package:intl/intl.dart'; 

class BotTreatmentDate extends StatefulWidget {
  final TextEditingController controller;
  const BotTreatmentDate({super.key, required this.controller});

  @override
  State<BotTreatmentDate> createState() => _BotTreatmentDateState();
}

class _BotTreatmentDateState extends State<BotTreatmentDate> {
  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Treatment Date", style: textStyle.loginTextFormStyle),
        const SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(169, 231, 230, 230),
            borderRadius: BorderRadius.circular(8.53),
          ),
          child: TextFormField(
            controller: widget.controller,
            readOnly: true,
            onTap: () async {
              DateTime? picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
              );
              if (picked != null) {
                String formattedDate = DateFormat('yyyy-MM-dd').format(picked);
                setState(() {
                  widget.controller.text = formattedDate;
                });
              }
            },
            decoration: const InputDecoration(
              hintText: "Select date",
              border: OutlineInputBorder(borderSide: BorderSide.none),
              suffixIcon: Icon(Icons.calendar_today),
            ),
          ),
        ),
      ],
    );
  }
}
