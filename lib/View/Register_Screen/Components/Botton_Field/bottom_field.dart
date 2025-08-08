import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/Components/bot_Advance.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/Components/bot_Balance.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/Components/bot_Discount.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/Components/bot_Treatment_Date.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/Components/bottom_Amount.dart';

class BottomField extends StatelessWidget {
  final TextEditingController dateController,amountController,disController,balanController,advanceController;
   const BottomField({super.key, required this.dateController, required this.amountController, required this.disController, required this.balanController, required this.advanceController});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          BottomAmount(amountController: amountController,),
          SizedBox(height: 10,),
          BotDiscount(disController: disController,),
          SizedBox(height: 10,),
          BotAdvance(advanceController: advanceController,),
          SizedBox(height: 10,),
          BotBalance(balanController: balanController,),
          SizedBox(height: 10,),
          BotTreatmentDate(controller:dateController ,),
        ],
      ),
    );
  }
}