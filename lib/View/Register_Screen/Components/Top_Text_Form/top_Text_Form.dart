import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/Components/top_Address.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/Components/top_Branch.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/Components/top_Location.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/Components/top_Name.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/Components/top_Whatsapp.dart';

class TopTextForm extends StatelessWidget {
  const TopTextForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          TopName(),
          SizedBox(height: 10,),
          TopWhatsapp(),
          SizedBox(height: 10,),
          TopAddress(),
          SizedBox(height: 10,),
          TopLocation(),
          SizedBox(height: 10,),
          TopBranch(),
        ],
      ),
    );
  }
}