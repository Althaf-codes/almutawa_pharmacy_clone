import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:go_router/go_router.dart';
import 'package:pharmacy_app/model/cart_model.dart';
import 'package:pharmacy_app/payment/stripe_service.dart';
import 'package:pharmacy_app/provider/bottomnav_provider.dart';
import 'package:pharmacy_app/provider/cart_provider.dart';
import 'package:pharmacy_app/screens/cart/components/cart_card_widget.dart';
import 'package:pharmacy_app/screens/cart/components/empty_cart_screen.dart';
import 'package:pharmacy_app/screens/cart/components/order_summary_widget.dart';
import 'package:pharmacy_app/utils/constants.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late ScrollController _scrollController;
  late TextEditingController _textEditingController;
  @override
  void initState() {
    _scrollController = ScrollController();
    _textEditingController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size(double.infinity, 60),
        child: AppBar(
          backgroundColor: AppConstants.lightGreenColor,
          surfaceTintColor: AppConstants.lightGreenColor,
          centerTitle: true,
          title: Text(
            "My Cart",
            style: AppConstants.h1Bold.copyWith(letterSpacing: 1),
          ),
        ),
      ),
      body: Consumer<CartProvider>(builder: (context, value, child) {
        if (value.cartProduct.isEmpty) {
          return const EmptyCartScreen();
        }
        List<Cart> cartItems = value.cartProduct;
        final double subTotal = value.getTotalPrice();
        final double totaldiscounted = value.getTotalPriceAfterDiscount();
        const double shippingCharge = 0.400;
        return SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              ...List.generate(
                  cartItems.length,
                  (index) => CartCard(
                        cartItem: cartItems[index],
                        quantity: cartItems[index].quantity,
                        onDecrease: () {
                          if (cartItems[index].quantity > 1) {
                            value.decreaseQuantity(
                                context, cartItems[index].product.id);
                          }
                        },
                        onIncrease: () {
                          value.increaseQuantity(cartItems[index].product.id);
                        },
                        onRemove: () {
                          value.removeProduct(context,
                              productId: cartItems[index].product.id);
                        },
                      )),
              // cartCard(context),
              // cartCard(context),
              // cartCard(context),
              // cartCard(context),
              SizedBox(
                height: 150,
                width: MediaQuery.of(context).size.width,
                // color: Colors.blue,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(width: 20),
                          Text(
                            "%",
                            style: AppConstants.h2Normal.copyWith(
                              fontSize: 20,
                            ),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Text(
                            "Add a Coupon Code",
                            style: AppConstants.subHeadingBlack
                                .copyWith(fontSize: 14),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            height: 50,
                            width: MediaQuery.of(context).size.width * 0.6,
                            // padding: const EdgeInsets.only(left: 4),
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: AppConstants.lightBlackColor),
                                color: AppConstants.whiteColor,
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(8))),
                            child: TextField(
                              // showCursor: true,

                              style: const TextStyle(
                                color: AppConstants.blackColor,
                              ),
                              onTap: () {},
                              onChanged: (val) {},
                              textAlign: TextAlign.justify,
                              textAlignVertical: TextAlignVertical.top,
                              controller: _textEditingController,
                              decoration: const InputDecoration(
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(8)),
                                      borderSide: BorderSide(
                                          color: AppConstants.greenColor)),
                                  contentPadding: EdgeInsets.all(10),
                                  border: InputBorder.none,
                                  focusColor: Colors.transparent,
                                  alignLabelWithHint: true,
                                  hintText: 'Promo code',
                                  hintStyle: AppConstants.subHeadingBlack
                                  // fontWeight: FontWeight.w600,

                                  ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Center(
                              child: Container(
                                height: 45,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                    color: AppConstants.greenColor,
                                    borderRadius: BorderRadius.circular(8)),
                                alignment: Alignment.center,
                                child: Text(
                                  "Apply",
                                  style: AppConstants.subHeadingWhite.copyWith(
                                    color: AppConstants.whiteColor,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              orderSummaryWidget(context,
                  subtotal: subTotal,
                  discount: subTotal - totaldiscounted,
                  shippingCharge: shippingCharge),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Provider.of<BottomNavProvider>(context, listen: false)
                            .setIndex(0, context);
                      },
                      child: Container(
                        height: 45,
                        width: MediaQuery.of(context).size.width * 0.45,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            border: Border.all(color: AppConstants.greenColor),
                            borderRadius: BorderRadius.circular(8)),
                        alignment: Alignment.center,
                        child: Text(
                          "Continue Shopping",
                          style: AppConstants.subHeadingWhite.copyWith(
                            color: AppConstants.greenColor,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        StripeService.instance.makePayment(
                            context,
                            (subTotal -
                                (subTotal - totaldiscounted) +
                                shippingCharge));
                      },
                      child: Container(
                        height: 45,
                        width: MediaQuery.of(context).size.width * 0.45,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: AppConstants.greenColor,
                            borderRadius: BorderRadius.circular(8)),
                        alignment: Alignment.center,
                        child: Text(
                          "Checkout",
                          style: AppConstants.subHeadingWhite.copyWith(
                            color: AppConstants.whiteColor,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 50,
              ),
            ],
          ),
        );
      }),
    );
  }
}
