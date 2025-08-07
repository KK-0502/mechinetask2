import 'package:flutter/material.dart';

class RegisterTopBar extends StatelessWidget {
  const RegisterTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back)),
        IconButton(onPressed: (){}, icon: Icon(Icons.notifications_on_outlined))
      ],
    );
  }
}