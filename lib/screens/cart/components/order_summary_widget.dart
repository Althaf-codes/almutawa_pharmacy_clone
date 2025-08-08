import 'package:flutter/material.dart';
import 'package:pharmacy_app/common/widgets/custom_icons.dart';
import 'package:pharmacy_app/utils/constants.dart';

Widget orderSummaryWidget(BuildContext context,
    {required double subtotal,
    required double discount,
    required double shippingCharge}) {
  return Container(
    // height: 300,
    width: MediaQuery.of(context).size.width,
    padding: const EdgeInsets.all(20),
    child: Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(
              CustomIcons.newspaper,
              color: AppConstants.blackColor,
              size: 18,
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              "Order Summary",
              style: AppConstants.headingBlack,
            )
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        orderSummaryItem(title: "Subtotal", price: subtotal),
        orderSummaryItem(title: "Discount", price: discount),
        orderSummaryItem(title: "Shipping", price: shippingCharge),
        orderSummaryItem(
            title: "Subtotal with Discount",
            price: subtotal - discount + shippingCharge)
      ],
    ),
  );
}

Widget orderSummaryItem({required String title, required double price}) {
  return Padding(
    padding: const EdgeInsets.only(top: 8.0, left: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppConstants.subHeadingBlack
              .copyWith(color: AppConstants.blackColor, fontSize: 13),
        ),
        Text(
          "${price.toStringAsFixed(3)} KWD",
          style: AppConstants.subHeadingBlackBold.copyWith(
            color: AppConstants.blackColor,
            fontSize: 13,
            letterSpacing: 1,
          ),
        ),
      ],
    ),
  );
}
