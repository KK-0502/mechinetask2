import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class TopLocation extends StatelessWidget {
  final TextEditingController locationController;
  const TopLocation({super.key, required this.locationController});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Location",style: textStyle.loginTextFormStyle,),
        SizedBox(height: 5,),
        Container(
          decoration: BoxDecoration(
            color: Color.fromARGB(169, 231, 230, 230),
            borderRadius: BorderRadius.circular(8.53),
          ),
          child: TextFormField(
            controller: locationController,
            decoration: InputDecoration(
              hint: Text("Choose your location"),
              border: OutlineInputBorder(borderSide: BorderSide.none),
              suffixIcon: Icon(Icons.keyboard_arrow_down_outlined,color: Color(0XFF006837),)
            ),
          ),
        ),
      ],
    );
  }
}