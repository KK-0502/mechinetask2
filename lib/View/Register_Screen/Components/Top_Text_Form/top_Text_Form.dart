import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/Components/top_Address.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/Components/top_Branch.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/Components/top_Location.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/Components/top_Name.dart';
import 'package:mechinetask1/View/Register_Screen/Components/Top_Text_Form/Components/top_Whatsapp.dart';

class TopTextForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController whatsappController;
  final TextEditingController addressController;
  final TextEditingController locationController;
  final TextEditingController branchController;
  const TopTextForm({
    super.key,
    required this.nameController,
    required this.whatsappController,
    required this.addressController,
    required this.locationController,
    required this.branchController,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          TopName(nameController: nameController),
          SizedBox(height: 10),
          TopWhatsapp(whatsappController: whatsappController),
          SizedBox(height: 10),
          TopAddress(addressController: addressController),
          SizedBox(height: 10),
          TopLocation(locationController: locationController),
          SizedBox(height: 10),
          TopBranch(branchController: branchController),
        ],
      ),
    );
  }
}
