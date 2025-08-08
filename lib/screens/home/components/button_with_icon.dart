import 'package:flutter/material.dart';
import 'package:pharmacy_app/utils/constants.dart';

Widget buttonWithIcon(BuildContext context,
    {required String title, required VoidCallback ontap}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12),
    child: SizedBox(
      height: 50,
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton.icon(
          iconAlignment: IconAlignment.end,
          icon: const Icon(
            Icons.arrow_forward_ios,
            size: 22,
            color: AppConstants.blackColor,
          ),
          style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.whiteColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.all(12)),
          onPressed: ontap,
          label: Row(
            children: [
              Text(
                title,
                style: AppConstants.headingBlack
                    .copyWith(letterSpacing: 1, fontSize: 12),
              ),
              const Spacer()
            ],
          )),
    ),
  );
}
