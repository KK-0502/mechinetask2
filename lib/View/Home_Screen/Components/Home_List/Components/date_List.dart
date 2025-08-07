import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class DateList extends StatelessWidget {
  const DateList({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Padding(
      padding: const  EdgeInsets.only(left: 20,top: 10),
      child: Row(
        children: [
          Row(
            children: [
              Icon(Icons.calendar_today_outlined,color: Color(0xFFF24E1E),size: 15,),
              SizedBox(width: 5,),
              Text("31/01/2024",style: textStyle.dateStyle,),
            ],
          ),
          SizedBox(width: 10,),
          Row(
            children: [
              Icon(Icons.people_outlined,color: Color(0xFFF24E1E),size: 15,),
              SizedBox(width: 5,),
              Text("Jithesh",style: textStyle.dateStyle,),
            ],
          ),
        ],
      ),
    );
  }
}