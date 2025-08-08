import 'package:flutter/material.dart';
import 'package:pharmacy_app/utils/constants.dart';

class ColorDetailPage extends StatelessWidget {
  const ColorDetailPage(
      {super.key,
      required this.routeName,
      required this.title,
      this.materialIndex = 500});
  final String routeName;
  final String title;
  final int materialIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: color,
        title: Text(
          '$title[$materialIndex]',
        ),
      ),
      body: SizedBox(
        // color: color[materialIndex],
        child: Center(
          child: Text(
            routeName,
            style: AppConstants.subHeadingBlack,
          ),
        ),
      ),
    );
  }
}
