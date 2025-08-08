import 'package:flutter/material.dart';
import 'package:pharmacy_app/utils/constants.dart';

Widget filterButton(
    {required IconData icondata,
    required String title,
    required VoidCallback ontap}) {
  return GestureDetector(
    onTap: ontap,
    child: Container(
        // height: 40,
        // width: 200,

        color: const Color.fromARGB(255, 180, 245, 213),
        padding: const EdgeInsets.all(12),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icondata,
              size: 22,
              color: AppConstants.greenColor,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              title,
              style: AppConstants.subHeadingBlack
                  .copyWith(letterSpacing: 1, fontWeight: FontWeight.w400),
            ),
          ],
        )),
  );
}
