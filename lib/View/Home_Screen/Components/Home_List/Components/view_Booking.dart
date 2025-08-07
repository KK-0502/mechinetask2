import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class ViewBooking extends StatelessWidget {
  const ViewBooking({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Padding(
      padding:  EdgeInsets.only(left: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("View Booking details",style: textStyle.viewBookingStyle,),
          IconButton(onPressed: (){}, icon:Icon(Icons.keyboard_arrow_right_outlined,color: Color(0xFF006837),))
        ],
      ),
    );
  }
}