import 'package:flutter/material.dart';
import 'package:pharmacy_app/utils/constants.dart';

class EmptyCartScreen extends StatelessWidget {
  const EmptyCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Container(
            height: 200,
            width: 200,
            decoration: const BoxDecoration(
                color: AppConstants.whiteColor,
                image: DecorationImage(
                    image: AssetImage(AppConstants.emptyCartLogo),
                    fit: BoxFit.cover)),
          ),
        ),
        const SizedBox(
          height: 15,
        ),
        Text(
          "Cart is empty",
          style: AppConstants.h1Normal
              .copyWith(fontSize: 28, letterSpacing: 1, wordSpacing: 1),
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          "Please add item to the cart",
          style: AppConstants.h1Normal
              .copyWith(color: AppConstants.lightBlackColor, wordSpacing: 1),
        )
      ],
    );
  }
}
