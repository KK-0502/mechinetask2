import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class PackageDetails extends StatelessWidget {
  const PackageDetails({super.key});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Text("Couple Combo Package (Rejuven)", maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style:textStyle.packageStyle,
        ),
    );
  }
}