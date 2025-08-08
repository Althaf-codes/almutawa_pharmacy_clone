import 'package:flutter/material.dart';
import 'package:pharmacy_app/utils/constants.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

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
              "My Profile",
              style: AppConstants.h1Bold.copyWith(letterSpacing: 1),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                const SizedBox(
                  height: 20,
                ),
                SizedBox(
                    height: 60,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: AppConstants.greenColor,
                          child: Text(
                            "T",
                            style: AppConstants.h1Normal
                                .copyWith(color: AppConstants.whiteColor),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Login / Register",
                              style: AppConstants.h2Normal.copyWith(
                                  color: AppConstants.greenColor,
                                  letterSpacing: 1),
                            ),
                            Text(
                              "Login for faster checkout",
                              style: AppConstants.h2Normal.copyWith(
                                  color: AppConstants.lightBlackColor,
                                  fontSize: 13,
                                  letterSpacing: 1,
                                  wordSpacing: 1),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Center(
                          child: IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: AppConstants.lightBlackColor,
                                size: 18,
                              )),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                      ],
                    )),
                const SizedBox(
                  height: 20,
                ),
                Divider(
                    height: 1,
                    thickness: 1,
                    endIndent: 20,
                    indent: 20,
                    color: Colors.grey[300]),
                accountItem(
                    title: "Add GiftCard",
                    iconData: Icons.card_giftcard,
                    ontap: () {}),
                Divider(
                    height: 1,
                    thickness: 1,
                    endIndent: 20,
                    indent: 20,
                    color: Colors.grey[300]),
                accountItem(
                    title: "Order History",
                    iconData: Icons.history_outlined,
                    ontap: () {}),
                Divider(
                    height: 1,
                    thickness: 1,
                    endIndent: 20,
                    indent: 20,
                    color: Colors.grey[300]),
                accountItem(
                    title: '''
Manage Notification
Please go to Settings>
Notifications for the 
'AlMutawaPharmacy' app ''',
                    iconData: Icons.notifications_none_outlined,
                    ontap: () {}),
                Divider(height: 1, thickness: 5, color: Colors.grey[300]),
                accountItem(
                    title: "Show Notifications",
                    iconData: Icons.notifications_on_outlined,
                    ontap: () {}),
                Divider(height: 1, thickness: 5, color: Colors.grey[300]),
                accountItem(
                    title: "Terms & Conditions",
                    iconData: Icons.note_outlined,
                    ontap: () {}),
                Divider(
                    height: 1,
                    thickness: 1,
                    endIndent: 20,
                    indent: 20,
                    color: Colors.grey[300]),
                accountItem(
                    title: "Privacy & Policy",
                    iconData: Icons.sticky_note_2_outlined,
                    ontap: () {}),
                Divider(
                    height: 1,
                    thickness: 1,
                    endIndent: 20,
                    indent: 20,
                    color: Colors.grey[300]),
                accountItem(
                    title: "About Us",
                    iconData: Icons.info_outline,
                    ontap: () {}),
                Divider(
                    height: 1,
                    thickness: 1,
                    endIndent: 20,
                    indent: 20,
                    color: Colors.grey[300]),
                accountItem(
                    title: "Contact Us",
                    iconData: Icons.contact_support_sharp,
                    ontap: () {}),
                Divider(
                    height: 1,
                    thickness: 1,
                    endIndent: 20,
                    indent: 20,
                    color: Colors.grey[300]),
              ],
            ),
          ),
        ));
  }

  Widget accountItem({
    required String title,
    required IconData iconData,
    required VoidCallback ontap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
              onPressed: () {},
              icon: Icon(
                iconData,
                color: AppConstants.lightBlackColor,
                size: 24,
              )),
          const SizedBox(
            width: 10,
          ),
          Text(
            title,
            style: AppConstants.h2Normal.copyWith(fontSize: 14),
          ),
          const Spacer(),
          IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.arrow_forward_ios_outlined,
                color: AppConstants.lightBlackColor,
                size: 18,
              )),
          const SizedBox(
            width: 10,
          ),
        ],
      ),
    );
  }
}
