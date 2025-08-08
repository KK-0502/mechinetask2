import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class TopWhatsapp extends StatelessWidget {
  final TextEditingController whatsappController;
  const TopWhatsapp({super.key, required this.whatsappController});

  @override
  Widget build(BuildContext context) {
   TestDecoration textStyle = TestDecoration();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Whatsapp Number",style: textStyle.loginTextFormStyle,),
        SizedBox(height: 5,),
        Container(
          decoration: BoxDecoration(
            color: Color.fromARGB(169, 231, 230, 230),
            borderRadius: BorderRadius.circular(8.53),
          ),
          child: TextFormField(
            controller:whatsappController,
            decoration: InputDecoration(
              hint: Text("Enter your Whatsapp number"),
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
          ),
        ),
      ],
    );
}
}