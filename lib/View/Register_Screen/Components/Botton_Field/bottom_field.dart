import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/Components/bot_Advance.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/Components/bot_Balance.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/Components/bot_Discount.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/Components/bot_Treatment_Date.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/Components/bottom_Amount.dart';

class BottomField extends StatelessWidget {
  const BottomField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          BottomAmount(),
          SizedBox(height: 10,),
          BotDiscount(),
          SizedBox(height: 10,),
          BotAdvance(),
          SizedBox(height: 10,),
          BotBalance(),
          SizedBox(height: 10,),
          BotTreatmentDate(),
        ],
      ),
    );
  }
}