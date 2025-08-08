import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';
import 'package:mechinetask1/View_Model/Register_Provider/register_Provider.dart';
import 'package:provider/provider.dart';

class SaveButton extends StatelessWidget {
  final String name;
  final String executive;
  final String payment;
  final String phone;
  final String address;
  final double totalAmount;
  final double discountAmount;
  final double advanceAmount;
  final double balanceAmount;
  final String dateAndTime;
  final String id;
  final List<int> maleTreatmentIds;
  final List<int> femaleTreatmentIds;
  final String branch;
  final List<int> allTreatments;

  const SaveButton({
    super.key,
    required this.name,
    required this.executive,
    required this.payment,
    required this.phone,
    required this.address,
    required this.totalAmount,
    required this.discountAmount,
    required this.advanceAmount,
    required this.balanceAmount,
    required this.dateAndTime,
    required this.id,
    required this.maleTreatmentIds,
    required this.femaleTreatmentIds,
    required this.branch,
    required this.allTreatments,
  });

  @override
  Widget build(BuildContext context) {
    final registerProvider = Provider.of<RegisterProvider>(context);
    TestDecoration textStyle = TestDecoration();

    return Center(
      child: GestureDetector(
        onTap: () async {
          final success = await registerProvider.registerUser(
            name: name,
            executive: executive,
            payment: payment,
            phone: phone,
            address: address,
            totalAmount: totalAmount,
            discountAmount: discountAmount,
            advanceAmount: advanceAmount,
            balanceAmount: balanceAmount,
            dateAndTime: dateAndTime,
            id: id,
            maleTreatmentIds: maleTreatmentIds
                .map((e) => e.toString())
                .toList(),
            femaleTreatmentIds: femaleTreatmentIds
                .map((e) => e.toString())
                .toList(),
            branch: branch,
            allTreatments: allTreatments.map((e) => e.toString()).toList(),
          );

          if (success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Patient Registered Successfully")),
            );
          } else {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Registration Failed")));
          }
        },
        child: Container(
          width: 350,
          height: 50,
          decoration: BoxDecoration(
            color: Color(0xFF006837),
            borderRadius: BorderRadius.circular(8.52),
          ),
          child: Center(child: Text("Save", style: textStyle.registerButton)),
        ),
      ),
    );
  }
}
