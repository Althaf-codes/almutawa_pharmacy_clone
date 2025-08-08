import 'package:flutter/material.dart';
import 'package:pharmacy_app/common/widgets/custom_icons.dart';
import 'package:pharmacy_app/screens/persistent_tabbar/tab_item.dart';
import 'package:pharmacy_app/utils/constants.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation(
      {super.key, required this.currentTab, required this.onSelectTab});
  final TabItem currentTab;
  final ValueChanged<TabItem> onSelectTab;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 60,
        decoration: BoxDecoration(
            color: AppConstants.greenColor,
            borderRadius: BorderRadius.circular(20)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                onSelectTab(TabItem.home);
              },
              child: Icon(
                CustomIcons.home,
                size: 24,
                color: currentTab == TabItem.home
                    ? AppConstants.whiteColor
                    : AppConstants.lightWhiteColor,
              ),
            ),
            InkWell(
              onTap: () {
                onSelectTab(TabItem.allCategory);
              },
              child: Icon(
                CustomIcons.thThumbEmpty,
                size: 21,
                color: currentTab == TabItem.allCategory
                    ? AppConstants.whiteColor
                    : AppConstants.lightWhiteColor,
              ),
            ),
            InkWell(
              onTap: () {
                onSelectTab(TabItem.cart);
              },
              child: Badge.count(
                alignment: Alignment.topRight,
                count: 5,
                backgroundColor: AppConstants.orangeColor,
                // offset: const Offset(8, -8),
                textStyle: AppConstants.headingWhite,
                child: Icon(
                  Icons.shopping_cart_outlined,
                  size: 26,
                  color: currentTab == TabItem.cart
                      ? AppConstants.whiteColor
                      : AppConstants.lightWhiteColor,
                ),
              ),
            ),
            InkWell(
              onTap: () {
                onSelectTab(TabItem.search);
              },
              child: Icon(
                CustomIcons.search,
                size: 22,
                color: currentTab == TabItem.search
                    ? AppConstants.whiteColor
                    : AppConstants.lightWhiteColor,
              ),
            ),
            InkWell(
              onTap: () {
                onSelectTab(TabItem.account);
              },
              child: Icon(
                CustomIcons.personOutline,
                size: 28,
                color: currentTab == TabItem.account
                    ? AppConstants.whiteColor
                    : AppConstants.lightWhiteColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // BottomNavigationBar(
  //   type: BottomNavigationBarType.fixed,
  //   items: [
  //     _buildItem(TabItem.red),
  //     _buildItem(TabItem.green),
  //     _buildItem(TabItem.blue),
  //     _buildItem(TabItem.orange),
  //     _buildItem(TabItem.purple),
  //   ],
  //   onTap: (index) => onSelectTab(
  //     TabItem.values[index],
  //   ),
  //   currentIndex: currentTab.index,
  //   selectedItemColor: currentTab.color,
  // );

  // BottomNavigationBarItem _buildItem(TabItem tabItem) {
  //   return BottomNavigationBarItem(
  //     icon: Icon(
  //       Icons.layers,
  //       color: _colorTabMatching(tabItem),
  //     ),
  //     label: tabItem.name,
  //   );
  // }

  // Color _colorTabMatching(TabItem item) {
  //   return currentTab == item ? item.color : Colors.grey;
  // }
}
