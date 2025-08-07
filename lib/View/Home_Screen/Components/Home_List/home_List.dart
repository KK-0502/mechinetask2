import 'package:flutter/material.dart';
import 'package:mechinetask1/View/Home_Screen/Components/Home_List/Components/date_List.dart';
import 'package:mechinetask1/View/Home_Screen/Components/Home_List/Components/name_Patient.dart';
import 'package:mechinetask1/View/Home_Screen/Components/Home_List/Components/package_Details.dart';
import 'package:mechinetask1/View/Home_Screen/Components/Home_List/Components/view_Booking.dart';

class HomeList extends StatelessWidget {
  const HomeList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 5,
      itemBuilder: (context,index){
        return Padding(
          padding: const EdgeInsets.all(18.0),
          child: Container(
            width: 350,
            height: 166,
           decoration: BoxDecoration(
            color: Color(0xFFF1F1F1),
            borderRadius: BorderRadius.circular(10)
           ),
           child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NamePatient(index: index+1,),
              PackageDetails(),
              DateList(),
              Divider(),
              ViewBooking(),
            ],
           ),
          ),
        );
      });
  }
}