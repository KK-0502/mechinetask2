import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class TopName extends StatelessWidget {
  final TextEditingController nameController;
  const TopName({super.key, required this.nameController});

  @override
  Widget build(BuildContext context) {
   TestDecoration textStyle = TestDecoration();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Name",style: textStyle.loginTextFormStyle,),
        SizedBox(height: 5,),
        Container(
          decoration: BoxDecoration(
            color: Color.fromARGB(169, 231, 230, 230),
            borderRadius: BorderRadius.circular(8.53),
          ),
          child: TextFormField(
            controller: nameController,
            decoration: InputDecoration(
              hint: Text("Enter your full name"),
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
          ),
        ),
      ],
    );
}
}