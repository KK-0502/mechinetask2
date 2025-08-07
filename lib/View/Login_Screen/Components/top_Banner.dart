import 'package:flutter/material.dart';

class TopBanner extends StatelessWidget {
  const TopBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.267,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/image/banner.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(child: Image.asset("assets/image/logo.png")),
    );
  }
}
