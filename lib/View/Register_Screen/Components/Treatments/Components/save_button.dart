import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class SaveButtonTreat extends StatelessWidget {
  const SaveButtonTreat({super.key});

  @override
  Widget build(BuildContext context) {
   TestDecoration textStyle = TestDecoration();
    return Center(
      child: GestureDetector(
        onTap: (){
          Navigator.of(context).pop();
        },
        child: Container(
          width: 350,
          height: 50,
          decoration: BoxDecoration(color: Color(0xFF006837),
          borderRadius: BorderRadius.circular(8.52)
          ),
          child: Center(child: Text("Save",style: textStyle.registerButton,),),
        ),
      ),
    );
  }
}