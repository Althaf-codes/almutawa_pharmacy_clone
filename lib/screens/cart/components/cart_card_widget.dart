// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:pharmacy_app/common/screens/product_detail_screen.dart';
import 'package:pharmacy_app/common/widgets/custom_icons.dart';
import 'package:pharmacy_app/common/widgets/prefix_icon_button.dart';
import 'package:pharmacy_app/model/cart_model.dart';
import 'package:pharmacy_app/model/product_model.dart';
import 'package:pharmacy_app/provider/favorite_provider.dart';
import 'package:pharmacy_app/utils/constants.dart';

class CartCard extends StatelessWidget {
  int quantity;
  Cart cartItem;
  VoidCallback onDecrease;
  VoidCallback onIncrease;
  VoidCallback onRemove;
  CartCard({
    super.key,
    required this.quantity,
    required this.cartItem,
    required this.onDecrease,
    required this.onIncrease,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Container(
        height: 210,
        width: MediaQuery.of(context).size.width,
        color: AppConstants.whiteColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              // color: AppConstants.whiteColor,
              height: 160,
              width: MediaQuery.of(context).size.width,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ProductDetailScreen(
                                    productId: 1,
                                    product: cartItem.product,
                                    similarProducts: [],
                                  )));
                    },
                    child: Container(
                      height: 160,
                      width: MediaQuery.of(context).size.width * 0.35,
                      decoration: const BoxDecoration(
                          // color: AppConstants.whiteColor,
                          image: DecorationImage(
                              image: NetworkImage(
                                  "https://assets.digitalcontent.marksandspencer.app/images/w_1024,q_auto,f_auto/SD_07_T23_7283F_NC_X_EC_0/Prodigieuse-Boost-Vitamin-C-Glow-Boosting-Serum-30ml"),
                              fit: BoxFit.cover)),
                    ),
                  ),
                  Expanded(
                      child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ProductDetailScreen(
                                          productId: 1,
                                          product: Product.emptyProduct,
                                          similarProducts: [],
                                        )));
                          },
                          child: Text(
                            cartItem.product
                                .title, //  "Foligain Color Rescue for Graying Hair 60 Capsules Foligain Color Rescue for Graying Hair 60 Capsules",
                            style: AppConstants.headingBlack.copyWith(
                              // fontWeight: FontWeight.w500,
                              wordSpacing: 1,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Text(
                          cartItem.product.brandName, //  "Foligain",
                          style: AppConstants.subHeadingBlack.copyWith(
                            color: AppConstants.lightBlackColor,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              cartItem.product.hasStock
                                  ? "In Stock"
                                  : "Out of Stock",
                              style: AppConstants.subHeadingBlackBold.copyWith(
                                color: cartItem.product.hasStock
                                    ? AppConstants.greenColor
                                    : Colors.red,
                                letterSpacing: 1,
                              ),
                            ),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: onDecrease,
                                  child: Container(
                                    height: 25,
                                    width: 35,
                                    // padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppConstants.greenColor),
                                        borderRadius: const BorderRadius.only(
                                            bottomLeft: Radius.circular(5),
                                            topLeft: Radius.circular(5))),
                                    child: Center(
                                      child: Icon(
                                        Icons.remove,
                                        color: cartItem.quantity > 1
                                            ? AppConstants.blackColor
                                            : AppConstants.whiteColor,
                                        size: 15,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 25,
                                  width: 35,
                                  // padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: AppConstants.greenColor),
                                  ),
                                  child: Center(
                                      child: Text(
                                    quantity.toString(),
                                    style: AppConstants.subHeadingBlack
                                        .copyWith(
                                            color: AppConstants.blackColor),
                                  )),
                                ),
                                GestureDetector(
                                  onTap: onIncrease,
                                  child: Container(
                                    height: 25,
                                    width: 35,
                                    // padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppConstants.greenColor),
                                        borderRadius: const BorderRadius.only(
                                            topRight: Radius.circular(5),
                                            bottomRight: Radius.circular(5))),
                                    child: const Center(
                                      child: Icon(
                                        Icons.add,
                                        color: AppConstants.blackColor,
                                        size: 15,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),

                        const SizedBox(
                          height: 8,
                        ),
                        // Text(
                        //   "14.040 KWD",
                        //   style: AppConstants.subHeadingBlackBold.copyWith(
                        //     color: AppConstants.blackColor,
                        //     fontSize: 14,
                        //     letterSpacing: 1,
                        //   ),
                        // ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "KWD ${(cartItem.quantity * (cartItem.product.price - (cartItem.product.price * (cartItem.product.discount / 100)))).toStringAsFixed(3)}",
                              style: cartItem.product.hasDiscount
                                  ? AppConstants.subHeadingBlack.copyWith(
                                      color: AppConstants.orangeColor,
                                      fontSize: 15)
                                  : AppConstants.headingBlack.copyWith(
                                      color: AppConstants.blackColor,
                                      fontSize: 15),
                              overflow: TextOverflow.ellipsis,
                            ),
                            cartItem.product.hasDiscount
                                ? Text(
                                    "KWD ${(cartItem.quantity * cartItem.product.price).toStringAsFixed(3)}",
                                    style: AppConstants.headingBlack.copyWith(
                                        decoration: TextDecoration.lineThrough,
                                        fontSize: 14),
                                    overflow: TextOverflow.ellipsis,
                                  )
                                : const SizedBox.shrink()
                          ],
                        ),
                      ],
                    ),
                  )),
                ],
              ),
            ),
            SizedBox(
              // color: AppConstants.whiteColor,
              height: 50,
              width: MediaQuery.of(context).size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Consumer<FavoriteProvider>(builder: (context, value, child) {
                    bool hasMatch = value.hasMatch(product: cartItem.product);
                    return prefixIconButton(
                      height: 50,
                      width: MediaQuery.of(context).size.width * 0.4,
                      context,
                      title: "Save for Later",
                      ontap: () {
                        hasMatch
                            ? value.removeProduct(context,
                                product: cartItem.product)
                            : value.addProduct(context,
                                product: cartItem.product);
                      },
                      icon: Icon(hasMatch ? Icons.favorite : CustomIcons.heart,
                          size: 16,
                          color: hasMatch
                              ? AppConstants.greenColor
                              : AppConstants.blackColor),
                      bgColor: AppConstants.whiteColor,
                      titleStyle: AppConstants.subHeadingBlack,
                    );
                  }),
                  const VerticalDivider(
                    width: 1,
                    color: Colors.grey,
                    indent: 10,
                    endIndent: 10,
                  ),
                  prefixIconButton(
                    height: 50,
                    width: MediaQuery.of(context).size.width * 0.4,
                    context,
                    title: "Remove",
                    ontap: onRemove,
                    icon: const Icon(CustomIcons.trash,
                        size: 14, color: AppConstants.blackColor),
                    bgColor: AppConstants.whiteColor,
                    titleStyle: AppConstants.subHeadingBlack,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
