import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Botton_Field/bottom_field.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Register_Top_Pos.dart/register_Title.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Register_Top_Pos.dart/register_Top_Bar.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Save_Button/save_button.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/top_Text_Form.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Treatments/treatments.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  final nameController = TextEditingController();
  final whatsappController = TextEditingController();
  final addressController = TextEditingController();
  final locationController = TextEditingController();
  final branchController = TextEditingController();
  final treatmentController = TextEditingController();
  final maleController = TextEditingController();
  final femaleController = TextEditingController();
  final dateController = TextEditingController();
  final amountController = TextEditingController();
  final disController = TextEditingController();
  final balanController = TextEditingController();
  final advanceController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RegisterTopBar(),
              RegisterTitle(),
              Divider(),
              TopTextForm(
                nameController: nameController,
                whatsappController: whatsappController,
                addressController: addressController,
                locationController: locationController,
                branchController: branchController,
              ),
              Treatments(
                treatmentController: treatmentController,
                maleController: maleController,
                femaleController: femaleController,
              ),
              BottomField(
                dateController: dateController,
                amountController: amountController,
                disController: disController,
                balanController: balanController,
                advanceController: advanceController,
              ),
              SaveButton(
                name: nameController.text,
                executive: 'krishna',
                payment: 'cash',
                phone: whatsappController.text,
                address: addressController.text,
                totalAmount: double.tryParse(amountController.text) ?? 0.0,
                discountAmount: double.tryParse(disController.text) ?? 0.0,
                advanceAmount: double.tryParse(advanceController.text) ?? 0.0,
                balanceAmount: double.tryParse(balanController.text) ?? 0.0,
                dateAndTime: dateController.text,
                id: '',
                maleTreatmentIds: [2],
                femaleTreatmentIds: [2],
                branch: branchController.text,
                allTreatments: [2, 3, 4, 5],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
