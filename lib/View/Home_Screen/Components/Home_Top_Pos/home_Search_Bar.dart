import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            decoration: InputDecoration(
              hint: Text("Search for treatments",style: textStyle.searchHintStyle,),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              prefixIcon: Icon(Icons.search),
              contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
            ),
          ),
        ),
        SizedBox(width: 8),
        Container(
          width: 85.44,
          height: 50,
          decoration: BoxDecoration(
            color: Color(0xFF006837),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(child: Text("Search",style: textStyle.searchButtonText,))
        )
      ],
    );
  }
}
