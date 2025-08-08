import 'package:flutter/material.dart';

Widget prefixIconButton(BuildContext context,
    {required String title,
    required VoidCallback ontap,
    required double height,
    required double width,
    required Color bgColor,
    required Icon icon,
    required TextStyle titleStyle}) {
  return Expanded(
    child: GestureDetector(
      onTap: ontap,
      child: Container(
          height: height,
          // width: width,
          decoration: BoxDecoration(
              color: bgColor, borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.all(12),
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              const SizedBox(
                width: 10,
              ),
              Text(
                title,
                style: titleStyle,
              ),
            ],
          )),
    ),
  );
}




//  ElevatedButton.icon(
//         icon: const Icon(
//           CustomIcons.basket,
//           size: 22,
//           color: AppConstants.lightWhiteColor,
//         ),
//         style: ElevatedButton.styleFrom(
//             backgroundColor: AppConstants.greenColor,
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//             padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20)),
//         onPressed: ontap,
//         label: Row(
//           children: [
//             Text(
//               title,
//               style: AppConstants.headingWhite.copyWith(letterSpacing: 1),
//             ),
//             const Spacer()
//           ],
//         )),