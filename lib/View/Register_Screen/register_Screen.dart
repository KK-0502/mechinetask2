import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/bottom_field.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Register_Top_Pos.dart/register_Title.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Register_Top_Pos.dart/register_Top_Bar.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Save_Button/save_button.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/top_Text_Form.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Treatments/treatments.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RegisterTopBar(),
            RegisterTitle(),
            Divider(),
            TopTextForm(),
            Treatments(),
            BottomField(),
            SaveButton(),
          ],
        ),
      )),
    );
  }
}