import 'package:flutter/material.dart';
import 'package:pharmacy_app/provider/cart_provider.dart';
import 'package:provider/provider.dart';

import 'package:pharmacy_app/common/widgets/custom_icons.dart';
import 'package:pharmacy_app/model/product_model.dart';
import 'package:pharmacy_app/provider/favorite_provider.dart';
import 'package:pharmacy_app/utils/constants.dart';

class ProductShowcaseWidget extends StatelessWidget {
  final Product product;
  final bool hasBadge;
  final int maxlines;
  // bool hasDiscount = false,
  // bool isNew = false,
  // String discount = "",
  const ProductShowcaseWidget({
    super.key,
    required this.product,
    this.hasBadge = false,
    this.maxlines = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: 200,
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
                      color: AppConstants.whiteColor,
                      borderRadius: BorderRadius.only(
                        // topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                      image: DecorationImage(
                          scale: 0.5,
                          image: NetworkImage(
                            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTsqGUzHZO7Fqs1g53SOViDfzB09ogky21fJA&s",
                          ),
                          // "https://png.pngtree.com/png-clipart/20210606/original/pngtree-3d-beauty-cosmetics-product-design-png-image_6391024.jpg"),
                          // "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQu69ZYYlMJjXedqr6zDIIN6ks2gIMhLnHl5wVraGbLtU2Iitxr370VCpTLmnnzIkPYftQ&usqp=CAU"),
                          // "https://i.pinimg.com/736x/38/ed/6d/38ed6d7120bb550281c85ed65c3a901f.jpg"),
                          // "https://assets.digitalcontent.marksandspencer.app/images/w_1024,q_auto,f_auto/SD_07_T23_7283F_NC_X_EC_0/Prodigieuse-Boost-Vitamin-C-Glow-Boosting-Serum-30ml"),
                          fit: BoxFit.cover)),
                ),
                hasBadge
                    ? Positioned(
                        top: 0,
                        left: 0,
                        child: Container(
                            height: 25,
                            width: 40,
                            decoration: BoxDecoration(
                                color: product.isNew
                                    ? AppConstants.blackColor
                                    : Colors.red,
                                borderRadius: const BorderRadius.only(
                                    bottomRight: Radius.circular(12))),
                            child: product.isNew
                                ? Center(
                                    child: Text(
                                      "NEW",
                                      style:
                                          AppConstants.subHeadingWhite.copyWith(
                                        color: AppConstants.whiteColor,
                                      ),
                                    ),
                                  )
                                : Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 4.0),
                                        child: Text(
                                          product.discount.toInt().toString(),
                                          style: AppConstants.h2Bold.copyWith(
                                              color: AppConstants.whiteColor,
                                              fontSize: 9),
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 8.0),
                                        child: Text(
                                          "%",
                                          style: AppConstants.h1Bold.copyWith(
                                              color: AppConstants.whiteColor,
                                              fontSize: 12),
                                        ),
                                      ),
                                    ],
                                  )),
                      )
                    : const SizedBox.shrink(),
                Consumer<FavoriteProvider>(builder: (context, value, child) {
                  bool hasMatch = value.hasMatch(product: product);

                  return GestureDetector(
                    onTap: () {
                      hasMatch
                          ? Provider.of<FavoriteProvider>(context,
                                  listen: false)
                              .removeProduct(context, product: product)
                          : Provider.of<FavoriteProvider>(context,
                                  listen: false)
                              .addProduct(context, product: product);
                    },
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: EdgeInsets.only(top: 18, right: 18),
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
                            ? value.removeProduct(context,
                                productId: product.id)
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
            padding: const EdgeInsets.only(top: 8.0, left: 8, right: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.brandName, //"Biosline",
                  style: AppConstants.subHeadingBlack.copyWith(
                    color: AppConstants.greenColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(
                  height: 50,
                  child: Text(
                    product.title, //"Biosline Omega 3/6 60Sg Cap",
                    style: AppConstants.subHeadingBlack.copyWith(
                      fontSize: 14,
                    ),

                    maxLines: maxlines,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(
                  height: 6,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "KWD ${(product.price - (product.price * (product.discount / 100))).toStringAsFixed(3)}",
                      style: product.hasDiscount
                          ? AppConstants.headingBlack.copyWith(
                              color: AppConstants.orangeColor, fontSize: 13)
                          : AppConstants.headingBlack.copyWith(
                              color: AppConstants.blackColor, fontSize: 15),
                      overflow: TextOverflow.ellipsis,
                    ),
                    product.hasDiscount
                        ? Text(
                            "KWD ${product.price.toStringAsFixed(3)}",
                            style: AppConstants.subHeadingBlack.copyWith(
                                decoration: TextDecoration.lineThrough,
                                fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                          )
                        : const SizedBox.shrink()
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

// Widget productShowcaseWidget(
//   BuildContext context, {
//   required Product product,
//   // bool isNew = false,
//   // bool hasDiscount = false,
//   bool hasBadge = false,
//   // String discount = "",
//   int maxlines = 2,
// }) {
//   return Container(
//     height: 300,
//     width: 200,
//     decoration: BoxDecoration(
//         color: AppConstants.whiteColor,
//         borderRadius: BorderRadius.circular(12)),
//     child: Column(
//       children: [
//         SizedBox(
//           height: 160,
//           child: Stack(
//             children: [
//               Container(
//                 decoration: const BoxDecoration(
//                     color: AppConstants.whiteColor,
//                     borderRadius: BorderRadius.only(
//                       // topLeft: Radius.circular(12),
//                       topRight: Radius.circular(12),
//                     ),
//                     image: DecorationImage(
//                         scale: 0.5,
//                         image: NetworkImage(
//                             "https://png.pngtree.com/png-clipart/20210606/original/pngtree-3d-beauty-cosmetics-product-design-png-image_6391024.jpg"),
//                         // "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQu69ZYYlMJjXedqr6zDIIN6ks2gIMhLnHl5wVraGbLtU2Iitxr370VCpTLmnnzIkPYftQ&usqp=CAU"),
//                         // "https://i.pinimg.com/736x/38/ed/6d/38ed6d7120bb550281c85ed65c3a901f.jpg"),
//                         // "https://assets.digitalcontent.marksandspencer.app/images/w_1024,q_auto,f_auto/SD_07_T23_7283F_NC_X_EC_0/Prodigieuse-Boost-Vitamin-C-Glow-Boosting-Serum-30ml"),
//                         fit: BoxFit.cover)),
//               ),
//               hasBadge
//                   ? Positioned(
//                       top: 0,
//                       left: 0,
//                       child: Container(
//                           height: 25,
//                           width: 40,
//                           decoration: BoxDecoration(
//                               color: product.isNew
//                                   ? AppConstants.blackColor
//                                   : Colors.red,
//                               borderRadius: const BorderRadius.only(
//                                   bottomRight: Radius.circular(12))),
//                           child: product.isNew
//                               ? Center(
//                                   child: Text(
//                                     "NEW",
//                                     style:
//                                         AppConstants.subHeadingWhite.copyWith(
//                                       color: AppConstants.whiteColor,
//                                     ),
//                                   ),
//                                 )
//                               : Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceEvenly,
//                                   children: [
//                                     Padding(
//                                       padding: const EdgeInsets.only(left: 4.0),
//                                       child: Text(
//                                         product.discount.toInt().toString(),
//                                         style: AppConstants.h2Bold.copyWith(
//                                             color: AppConstants.whiteColor,
//                                             fontSize: 9),
//                                       ),
//                                     ),
//                                     Padding(
//                                       padding:
//                                           const EdgeInsets.only(right: 8.0),
//                                       child: Text(
//                                         "%",
//                                         style: AppConstants.h1Bold.copyWith(
//                                             color: AppConstants.whiteColor,
//                                             fontSize: 12),
//                                       ),
//                                     ),
//                                   ],
//                                 )),
//                     )
//                   : const SizedBox.shrink(),
//               InkWell(
//                 onTap: () {
//                   Provider.of<FavoriteProvider>(context, listen: false)
//                           .hasMatch(product: product)
//                       ? Provider.of<FavoriteProvider>(context, listen: false)
//                           .removeProduct(product: product)
//                       : Provider.of<FavoriteProvider>(context, listen: false)
//                           .addProduct(product: product);
//                 },
//                 child: Align(
//                   alignment: Alignment.topRight,
//                   child: Padding(
//                     padding: EdgeInsets.only(top: 18, right: 18),
//                     child: Icon(
//                       Provider.of<FavoriteProvider>(context, listen: false)
//                               .hasMatch(product: product)
//                           ? Icons.favorite
//                           : CustomIcons.heartEmpty,
//                       color: AppConstants.greenColor,
//                       size: 24,
//                     ),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 bottom: 0,
//                 right: 20,
//                 child: Container(
//                   height: 30,
//                   width: 30,
//                   // padding: const EdgeInsets.all(6),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(4),
//                       color: AppConstants.greenColor),
//                   child: const Center(
//                     child: Icon(
//                       Icons.add,
//                       color: AppConstants.whiteColor,
//                     ),
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.only(top: 8.0, left: 8, right: 8),
//           child: Column(
//             // mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(product.brandName, //"Biosline",
//                   style: AppConstants.subHeadingBlack.copyWith(
//                     color: AppConstants.greenColor,
//                   )),
//               Text(
//                 product.title, //"Biosline Omega 3/6 60Sg Cap",
//                 style: AppConstants.subHeadingBlack.copyWith(
//                   fontSize: 14,
//                 ),

//                 maxLines: maxlines,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               const SizedBox(
//                 height: 6,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     "KWD ${(product.price - (product.price * (product.discount / 100))).toStringAsFixed(3)}",
//                     style: product.hasDiscount
//                         ? AppConstants.subHeadingBlack.copyWith(
//                             color: AppConstants.orangeColor, fontSize: 15)
//                         : AppConstants.headingBlack.copyWith(
//                             color: AppConstants.blackColor, fontSize: 15),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   product.hasDiscount
//                       ? Text(
//                           "KWD ${product.price.toStringAsFixed(3)}",
//                           style: AppConstants.headingBlack.copyWith(
//                               decoration: TextDecoration.lineThrough,
//                               fontSize: 14),
//                           overflow: TextOverflow.ellipsis,
//                         )
//                       : const SizedBox.shrink()
//                 ],
//               ),
//             ],
//           ),
//         )
//       ],
//     ),
//   );
// }
