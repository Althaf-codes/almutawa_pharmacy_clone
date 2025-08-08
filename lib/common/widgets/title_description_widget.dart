import 'package:flutter/material.dart';
import 'package:pharmacy_app/utils/constants.dart';

Widget titleDescriptionWidget(
    {required String title, required String description}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppConstants.headingBlack,
        ),
        Text(
          description,
          style: AppConstants.subHeadingBlack
              .copyWith(color: AppConstants.lightBlackColor),
        )
      ],
    ),
  );
}
