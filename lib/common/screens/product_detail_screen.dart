// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:pharmacy_app/common/widgets/custom_icons.dart';
import 'package:pharmacy_app/common/widgets/prefix_icon_button.dart';
import 'package:pharmacy_app/common/widgets/related_product_section.dart';
import 'package:pharmacy_app/model/product_model.dart';
import 'package:pharmacy_app/provider/cart_provider.dart';
import 'package:pharmacy_app/screens/cart/cart_screen.dart';
import 'package:pharmacy_app/utils/constants.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;
  final Product product;
  final List<Product> similarProducts;
  const ProductDetailScreen({
    super.key,
    required this.productId,
    required this.product,
    required this.similarProducts,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late ScrollController _scrollController;

  @override
  void initState() {
    _scrollController = ScrollController();
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Expanded(
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.85,
                  child: ListView(
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    shrinkWrap: true,
                    controller: _scrollController,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: IconButton(
                              icon: const Icon(
                                Icons.arrow_back_ios_new_outlined,
                                color: AppConstants.blackColor,
                              ),
                              onPressed: () {
                                if (GoRouter.of(context).canPop()) {
                                  context.pop();
                                } else {
                                  context.go(
                                      '/home'); // or any other fallback route
                                }
                                // Navigator.pop(context);
                              },
                            ),
                          ),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: IconButton(
                                onPressed: () {},
                                icon: const Icon(
                                  CustomIcons.heartEmpty,
                                  color: AppConstants.greenColor,
                                  size: 22,
                                )),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: IconButton(
                                onPressed: () {},
                                icon: const Icon(
                                  Icons.share_outlined,
                                  color: AppConstants.blackColor,
                                  size: 26,
                                )),
                          ),
                        ],
                      ),
                      Container(
                        height: 300,
                        width: MediaQuery.of(context).size.width,
                        decoration: const BoxDecoration(
                            color: Colors.white,
                            image: DecorationImage(
                                image: NetworkImage(
                                    "https://assets.digitalcontent.marksandspencer.app/images/w_1024,q_auto,f_auto/SD_07_T23_7283F_NC_X_EC_0/Prodigieuse-Boost-Vitamin-C-Glow-Boosting-Serum-30ml"),
                                fit: BoxFit.cover)),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text(
                            widget.product.brandName,
                            style: AppConstants.headingBlack.copyWith(
                                color: AppConstants.greenColor,
                                letterSpacing: 1),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          widget.product.hasDiscount || widget.product.isNew
                              ? Container(
                                  height: 25,
                                  width: 45,
                                  decoration: BoxDecoration(
                                      color: widget.product.hasDiscount
                                          ? Colors.red
                                          : Colors.black,
                                      borderRadius: BorderRadius.circular(8),
                                      boxShadow: [
                                        BoxShadow(
                                            color: widget.product.hasDiscount
                                                ? Colors.red[900]!
                                                : Colors.grey[300]!,
                                            offset: const Offset(-1.5, 1.5)),
                                        const BoxShadow(
                                            color: Colors.white60,
                                            offset: Offset(1.5, -1.5))
                                      ]),
                                  child: widget.product.hasDiscount
                                      ? Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 4.0),
                                              child: Text(
                                                widget.product.discount
                                                    .toString(),
                                                style: AppConstants.h2Normal
                                                    .copyWith(
                                                        color: AppConstants
                                                            .whiteColor,
                                                        fontSize: 10),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 8.0),
                                              child: Text(
                                                "%",
                                                style: AppConstants.h1Normal
                                                    .copyWith(
                                                        color: AppConstants
                                                            .whiteColor,
                                                        fontSize: 12),
                                              ),
                                            ),
                                          ],
                                        )
                                      : Center(
                                          child: Text(
                                            "NEW",
                                            style: AppConstants.subHeadingWhite
                                                .copyWith(
                                              color: AppConstants.whiteColor,
                                            ),
                                          ),
                                        ),
                                )
                              : const SizedBox.shrink(),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        widget.product.title, //"Biosline Omega 3/6 60Sg Cap",
                        style: AppConstants.headingBlackBold.copyWith(
                          // fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text(
                            widget.product.sku, //"SKU : 3043632",
                            style: AppConstants.subHeadingBlackBold.copyWith(
                                color: AppConstants.lightBlackColor,
                                letterSpacing: 1),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Text(
                            widget.product.hasStock
                                ? "In Stock"
                                : "Out of Stock",
                            style: AppConstants.subHeadingBlackBold.copyWith(
                                color: widget.product.hasStock
                                    ? AppConstants.greenColor
                                    : Colors.red,
                                letterSpacing: 1),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text(
                            "KWD ${(widget.product.price - (widget.product.price * (widget.product.discount / 100))).toStringAsFixed(3)}",
                            style: AppConstants.headingBlack.copyWith(
                                color: const Color.fromARGB(255, 211, 119, 13),
                                fontSize: 16),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Text(
                            "KWD ${widget.product.price.toStringAsFixed(3)}",
                            style: AppConstants.subHeadingBlack.copyWith(
                              fontSize: 14,
                              color: AppConstants.greenColor,
                              decoration: TextDecoration.lineThrough,
                            ),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Divider(
                        height: 10,
                        color: Colors.grey[300],
                        thickness: 10,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: ExpansionTile(
                          shape: const RoundedRectangleBorder(),
                          tilePadding: const EdgeInsets.only(left: 4),
                          backgroundColor: AppConstants.whiteColor,
                          collapsedBackgroundColor: AppConstants.whiteColor,
                          title: Text(
                            "Description",
                            style: AppConstants.h2Normal
                                .copyWith(letterSpacing: 1),
                            textAlign: TextAlign.start,
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0, vertical: 12),
                              child: MarkdownBody(
                                data: widget.product.description,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),

//                             Container(
//                               // height: 300,
//                               color: Colors.white,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [

//                                   titleDescriptionWidget(
//                                       title: "About the product",
//                                       description:
//                                           "Colors fixing cream for color-treated and bleached hair. Seals the cuticle and prevents the color loss after washing, prolonging the durationnd quality of the color over time. No rinse needed"),
//                                   const SizedBox(
//                                     height: 10,
//                                   ),
//                                   titleDescriptionWidget(
//                                       title: "Benefits:", description: '''
//  - A very effective product to use after color treatment.
// - No rinse
// - Paraben, sulfate, silicone and allergen-free formula
//                         '''),
//                                   const SizedBox(
//                                     height: 10,
//                                   ),
//                                   titleDescriptionWidget(
//                                       title: "How to use?",
//                                       description:
//                                           "Apply evenly on wet hair and work in, massaging gently")
//                                 ],
//                               ),
//                             )
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      RelatedProductSection(
                        title: 'You May Also Like',
                        similarProducts: widget.similarProducts,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                // height: 70,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Total:',
                            style: AppConstants.subHeadingBlack.copyWith(
                                color: AppConstants.lightBlackColor,
                                letterSpacing: 1),
                          ),
                          Text(
                              "KWD ${(widget.product.price - (widget.product.price * (widget.product.discount / 100))).toStringAsFixed(3)}",
                              style: AppConstants.headingBlack.copyWith(
                                  fontSize: 13,
                                  color: AppConstants.orangeColor)),
                          Text(
                            "KWD ${widget.product.price.toStringAsFixed(3)}",
                            style: AppConstants.subHeadingBlack.copyWith(
                              color: AppConstants.greenColor,
                              decoration: TextDecoration.lineThrough,
                            ),
                          )
                        ],
                      ),
                      const SizedBox(
                        width: 30,
                      ),
                      Consumer<CartProvider>(builder: (context, value, child) {
                        bool containsProduct =
                            value.containsProduct(widget.product);

                        return prefixIconButton(
                          height: 50,
                          // width: MediaQuery.of(context).size.width * 0.2,
                          width: 100,
                          context,
                          title: containsProduct ? "Go to Cart" : "Add to Cart",
                          ontap: () {
                            containsProduct
                                ? Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const CartScreen()))
                                : value.addProduct(context,
                                    product: widget.product);
                          },
                          icon: const Icon(Icons.shopping_bag_outlined,
                              size: 20, color: AppConstants.lightWhiteColor),
                          bgColor: AppConstants.greenColor,
                          titleStyle: AppConstants.subHeadingWhiteBold
                              .copyWith(letterSpacing: 1),
                        );
                      })
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
