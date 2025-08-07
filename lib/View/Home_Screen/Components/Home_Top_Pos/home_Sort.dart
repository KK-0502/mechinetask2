import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class HomeSort extends StatelessWidget {
  const HomeSort({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Padding(
      padding: const EdgeInsets.all(22.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Sort by :",style: textStyle.sortByHomeStyle,),
          Container(
            width: 169,
            height: 39,
            decoration: BoxDecoration(
              border: Border.all(),
              borderRadius: BorderRadius.circular(33),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Date",style: textStyle.homeDateStyle,),
                ),
                IconButton(onPressed: (){}, icon: Icon(Icons.keyboard_arrow_down_outlined,color: Color(0xFF389A4B),))
              ],
            ),
          ),
        ],
      ),
    );
  }
}