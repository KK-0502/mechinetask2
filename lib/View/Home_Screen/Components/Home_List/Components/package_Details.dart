import 'package:flutter/material.dart';
import 'package:mechinetask1/Common/test_Decorations.dart';

class PackageDetails extends StatelessWidget {
  final String package;
  const PackageDetails({super.key, required this.package});

  @override
  Widget build(BuildContext context) {
    TestDecoration textStyle = TestDecoration();
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Text(package, maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style:textStyle.packageStyle,
        ),
    );
  }
}