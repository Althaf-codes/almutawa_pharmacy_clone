import 'package:flutter/material.dart';
import 'package:pharmacy_app/utils/constants.dart';

Widget sortSelectionWidget(
    {required String title,
    required ValueChanged<bool?> onChanged,
    required checkboxValue}) {
  return Padding(
    padding: const EdgeInsets.only(
      left: 8.0,
      bottom: 4,
    ),
    child: Container(
      height: 60,
      decoration: BoxDecoration(
          color: AppConstants.whiteColor,
          borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: AppConstants.headingBlack.copyWith(
                  fontSize: 13,
                  color: AppConstants.lightBlackColor,
                  letterSpacing: 1),
            ),
          ),
          Checkbox.adaptive(
              value: checkboxValue,
              side: const BorderSide(color: AppConstants.greenColor, width: 2),
              checkColor: AppConstants.whiteColor,
              shape: const CircleBorder(),
              activeColor: AppConstants.greenColor,
              onChanged: onChanged),
        ],
      ),
    ),
  );
}
