import 'package:flutter/material.dart';
import 'package:pharmacy_app/model/product_model.dart';
import 'package:pharmacy_app/provider/cart_provider.dart';
import 'package:pharmacy_app/provider/favorite_provider.dart';
import 'package:pharmacy_app/utils/constants.dart';
import 'package:pharmacy_app/common/widgets/custom_icons.dart';
import 'package:provider/provider.dart';

Widget similarProductCard({required Product product}) {
  return Container(
    height: 300,
    width: 220,
    decoration: BoxDecoration(
        color: AppConstants.whiteColor,
        borderRadius: BorderRadius.circular(12)),
    child: Column(
      children: [
        SizedBox(
          height: 160,
          child: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      // topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    image: DecorationImage(
                        image: NetworkImage(
                            "https://assets.digitalcontent.marksandspencer.app/images/w_1024,q_auto,f_auto/SD_07_T23_7283F_NC_X_EC_0/Prodigieuse-Boost-Vitamin-C-Glow-Boosting-Serum-30ml"),
                        fit: BoxFit.cover)),
              ),
              // Positioned(
              //   top: 0,
              //   left: 0,
              //   child: Container(
              //     height: 25,
              //     width: 40,
              //     decoration: const BoxDecoration(
              //         color: Colors.red,
              //         borderRadius:
              //             BorderRadius.only(bottomRight: Radius.circular(12))),
              //     child: Row(
              //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.only(left: 4.0),
              //           child: Text(
              //             "-11",
              //             style: AppConstants.h2Bold.copyWith(
              //                 color: AppConstants.whiteColor, fontSize: 9),
              //           ),
              //         ),
              //         Padding(
              //           padding: const EdgeInsets.only(right: 8.0),
              //           child: Text(
              //             "%",
              //             style: AppConstants.h1Bold.copyWith(
              //                 color: AppConstants.whiteColor, fontSize: 12),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),

              Consumer<FavoriteProvider>(builder: (context, value, child) {
                bool hasMatch = value.hasMatch(product: product);

                return GestureDetector(
                  onTap: () {
                    hasMatch
                        ? Provider.of<FavoriteProvider>(context, listen: false)
                            .removeProduct(context, product: product)
                        : Provider.of<FavoriteProvider>(context, listen: false)
                            .addProduct(context, product: product);
                  },
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 18, right: 18),
                      child: Icon(
                        hasMatch ? Icons.favorite : CustomIcons.heartEmpty,
                        color: AppConstants.greenColor,
                        size: 24,
                      ),
                    ),
                  ),
                );
              }),
              Consumer<CartProvider>(builder: (context, value, child) {
                bool containsProduct = value.containsProduct(product);

                return Positioned(
                  bottom: 0,
                  right: 20,
                  child: GestureDetector(
                    onTap: () {
                      containsProduct
                          ? value.removeProduct(context, productId: product.id)
                          : value.addProduct(context, product: product);
                    },
                    child: Container(
                      height: 30,
                      width: 30,
                      // padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: AppConstants.greenColor),
                      child: Center(
                        child: Icon(
                          containsProduct ? Icons.check : Icons.add,
                          color: AppConstants.whiteColor,
                        ),
                      ),
                    ),
                  ),
                );
              })
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.brandName, // "Biosline",
                style: AppConstants.headingBlack.copyWith(
                    color: AppConstants.greenColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1),
              ),
              Text(
                product.title, //"Biosline Omega 3/6 60Sg Cap",
                style: AppConstants.h2Normal.copyWith(fontSize: 15),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(
                height: 6,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "KWD ${(product.price - (product.price * (product.discount / 100))).toStringAsFixed(3)}", //"KWD 14.040",
                    style: AppConstants.headingBlack.copyWith(
                        color: const Color.fromARGB(255, 211, 119, 13),
                        fontSize: 14),
                  ),
                  Text(
                    "KWD ${product.price.toStringAsFixed(3)}", //"KWD 15.600",
                    style: AppConstants.subHeadingBlack.copyWith(
                      fontSize: 13,
                      color: AppConstants.greenColor,
                      decoration: TextDecoration.lineThrough,
                    ),
                  )
                ],
              ),
            ],
          ),
        )
      ],
    ),
  );
}
