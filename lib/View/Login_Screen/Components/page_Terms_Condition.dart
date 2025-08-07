import 'package:flutter/material.dart';

class PageTermsCondition extends StatelessWidget {
  const PageTermsCondition({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(22.0),
      child: Center(
        child: Text.rich(
          TextSpan(
            style: const TextStyle(fontSize: 12, color: Colors.black),
            children: [
              const TextSpan(
                text:
                    "By creating or logging into an account you are agreeing\nwith our ",
              ),
              const TextSpan(
                text: "Terms and Conditions ",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const TextSpan(
                text: "and ",
              ),
              const TextSpan(
                text: "Privacy Policy.",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
