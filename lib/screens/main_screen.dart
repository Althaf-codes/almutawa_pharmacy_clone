import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pharmacy_app/provider/bottomnav_provider.dart';
import 'package:pharmacy_app/provider/cart_provider.dart';
import 'package:pharmacy_app/utils/constants.dart';
import 'package:pharmacy_app/common/widgets/custom_icons.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  final Widget child;
  const MainScreen({super.key, required this.child});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // late int _currentIndex;

  @override
  void initState() {
    // _currentIndex = 0;
    super.initState();
  }

  // final _tabs = [
  //   '/home',
  //   '/allcategory',
  //   '/cart',
  //   '/search',
  //   '/account',
  // ];

  // void onchange(int index) {
  //   setState(() {
  //     _currentIndex = index;
  //   });
  //   context.go(_tabs[index]);
  // }

  // final List<Widget> _screens = const [
  //   HomeScreen(),
  //   AllCategoryScreen(),
  //   CartScreen(),
  //   SearchScreen(),
  //   AccountScreen()
  // ];

  @override
  Widget build(BuildContext context) {
    // print("The current index is ${_currentIndex}");
    return Consumer<BottomNavProvider>(builder: (context, value, child) {
      final currentIndex = value.currentIndex;
      return Scaffold(
          body: widget.child,
          bottomNavigationBar: Padding(
            padding:
                const EdgeInsets.only(bottom: 12, left: 10, right: 10, top: 5),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              height: 50,
              decoration: BoxDecoration(
                  color: AppConstants.greenColor,
                  borderRadius: BorderRadius.circular(20)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      value.setIndex(0, context);
                      // onchange(0);
                    },
                    child: Icon(
                      CustomIcons.home,
                      size: 24,
                      color: currentIndex == 0
                          ? AppConstants.whiteColor
                          : AppConstants.lightWhiteColor,
                    ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      value.setIndex(1, context);

                      // onchange(1);
                    },
                    child: Icon(
                      CustomIcons.thThumbEmpty,
                      size: 21,
                      color: currentIndex == 1
                          ? AppConstants.whiteColor
                          : AppConstants.lightWhiteColor,
                    ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      value.setIndex(2, context);

                      // onchange(2);
                    },
                    child: Consumer<CartProvider>(
                        builder: (context, value, child) {
                      if (value.cartProduct.isNotEmpty) {
                        return Badge.count(
                          alignment: Alignment.topRight,
                          count: value.cartProduct.length,
                          backgroundColor: AppConstants.orangeColor,
                          // offset: const Offset(8, -8),
                          textStyle: AppConstants.subHeadingWhite,
                          child: Icon(
                            Icons.shopping_cart_outlined,
                            size: 26,
                            color: currentIndex == 2
                                ? AppConstants.whiteColor
                                : AppConstants.lightWhiteColor,
                          ),
                        );
                      } else {
                        return Icon(
                          Icons.shopping_cart_outlined,
                          size: 26,
                          color: currentIndex == 2
                              ? AppConstants.whiteColor
                              : AppConstants.lightWhiteColor,
                        );
                      }
                    }),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      value.setIndex(3, context);
                      // onchange(3);
                    },
                    child: Icon(
                      CustomIcons.search,
                      size: 22,
                      color: currentIndex == 3
                          ? AppConstants.whiteColor
                          : AppConstants.lightWhiteColor,
                    ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      value.setIndex(4, context);

                      // onchange(4);
                    },
                    child: Icon(
                      CustomIcons.personOutline,
                      size: 28,
                      color: currentIndex == 4
                          ? AppConstants.whiteColor
                          : AppConstants.lightWhiteColor,
                    ),
                  ),
                ],
              ),
            ),
          ));
    });
  }
}



/*

Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(24)),
          child: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: onchange,
            selectedItemColor: AppConstants.whiteColor,
            backgroundColor: AppConstants.greenColor,
            unselectedItemColor: AppConstants.lightWhiteColor,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            items: const [
              BottomNavigationBarItem(
                  label: "",
                  icon: Padding(
                    padding: EdgeInsets.only(top: 8.0),
                    child: Icon(
                      CustomIcons.home,
                    ),
                  ),
                  backgroundColor: AppConstants.greenColor),
              BottomNavigationBarItem(
                  label: "",
                  icon: Padding(
                    padding: EdgeInsets.only(top: 8.0),
                    child: Icon(CustomIcons.th_thumb_empty),
                  ),
                  backgroundColor: AppConstants.greenColor),
              BottomNavigationBarItem(
                  label: "",
                  icon: Padding(
                    padding: EdgeInsets.only(top: 8.0),
                    child: Icon(CustomIcons.basket),
                  ),
                  backgroundColor: AppConstants.greenColor),
              BottomNavigationBarItem(
                  label: "",
                  icon: Padding(
                    padding: EdgeInsets.only(top: 8.0),
                    child: Icon(CustomIcons.search),
                  ),
                  backgroundColor: AppConstants.greenColor),
              BottomNavigationBarItem(
                  label: "",
                  icon: Padding(
                    padding: EdgeInsets.only(top: 8.0),
                    child: Icon(
                      // Icons.person_2_outlined,
                      CustomIcons.person_outline,
                      size: 30,
                    ),
                  ),
                  backgroundColor: AppConstants.greenColor),
            ],
          ),
        ),
      ),
    
    

*/