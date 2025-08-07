import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class TopBranch extends StatelessWidget {
  const TopBranch({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Branch",style: textStyle.loginTextFormStyle,),
        SizedBox(height: 5,),
        Container(
          decoration: BoxDecoration(
            color: Color.fromARGB(169, 231, 230, 230),
            borderRadius: BorderRadius.circular(8.53),
          ),
          child: TextFormField(
            decoration: InputDecoration(
              hint: Text("Select the branch"),
              border: OutlineInputBorder(borderSide: BorderSide.none),
              suffixIcon: Icon(Icons.keyboard_arrow_down_outlined,color: Color(0XFF006837),)
            ),
          ),
        ),
      ],
    );
}
}