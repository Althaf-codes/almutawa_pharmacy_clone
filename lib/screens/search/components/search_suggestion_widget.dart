import 'package:flutter/material.dart';
import 'package:pharmacy_app/utils/constants.dart';

Widget searchSuggestionWidget(
    {required String title, required VoidCallback ontap}) {
  return GestureDetector(
    onTap: ontap,
    child: Padding(
      padding: const EdgeInsets.only(
        left: 8.0,
        top: 8,
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: Colors.grey[350], borderRadius: BorderRadius.circular(12)),
        child: Text(
          title,
          style: AppConstants.subHeadingBlack.copyWith(
            color: AppConstants.lightBlackColor,
          ),
        ),
      ),
    ),
  );
}
  //  Wrap(
  //               children: [
  //                 Padding(
  //                   padding: const EdgeInsets.all(8.0),
  //                   child: Container(
  //                     padding: const EdgeInsets.all(12),
  //                     decoration: BoxDecoration(
  //                         color: Colors.grey[400],
  //                         borderRadius: BorderRadius.circular(12)),
  //                     child: Text(
  //                       "Panadol",
  //                       style: AppConstants.h2Normal.copyWith(
  //                         color: AppConstants.lightBlackColor,
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //                 Padding(
  //                   padding: const EdgeInsets.all(8.0),
  //                   child: Container(
  //                     padding: const EdgeInsets.all(12),
  //                     decoration: BoxDecoration(
  //                         color: Colors.grey[400],
  //                         borderRadius: BorderRadius.circular(12)),
  //                     child: Text(
  //                       "Moisturizer",
  //                       style: AppConstants.h2Normal.copyWith(
  //                         color: AppConstants.lightBlackColor,
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //                 Padding(
  //                   padding: const EdgeInsets.all(8.0),
  //                   child: Container(
  //                     padding: const EdgeInsets.all(12),
  //                     decoration: BoxDecoration(
  //                         color: Colors.grey[400],
  //                         borderRadius: BorderRadius.circular(12)),
  //                     child: Text(
  //                       "Cream",
  //                       style: AppConstants.h2Normal.copyWith(
  //                         color: AppConstants.lightBlackColor,
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //                 Padding(
  //                   padding: const EdgeInsets.all(8.0),
  //                   child: Container(
  //                     padding: const EdgeInsets.all(12),
  //                     decoration: BoxDecoration(
  //                         color: Colors.grey[400],
  //                         borderRadius: BorderRadius.circular(12)),
  //                     child: Text(
  //                       "Vitamin",
  //                       style: AppConstants.h2Normal.copyWith(
  //                         color: AppConstants.lightBlackColor,
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //                 Padding(
  //                   padding: const EdgeInsets.all(8.0),
  //                   child: Container(
  //                     padding: const EdgeInsets.all(12),
  //                     decoration: BoxDecoration(
  //                         color: Colors.grey[400],
  //                         borderRadius: BorderRadius.circular(12)),
  //                     child: Text(
  //                       "Flue",
  //                       style: AppConstants.h2Normal.copyWith(
  //                         color: AppConstants.lightBlackColor,
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             )
         
         

