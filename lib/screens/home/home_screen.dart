import 'package:flutter/material.dart';
import 'package:pharmacy_app/common/screens/categorywise_products_screen.dart';
import 'package:pharmacy_app/model/product_model.dart';
import 'package:pharmacy_app/payment/stripe_service.dart';
import 'package:pharmacy_app/provider/product_provider.dart';
import 'package:pharmacy_app/screens/home/components/banner_container.dart';
import 'package:pharmacy_app/screens/home/components/button_with_icon.dart';
import 'package:pharmacy_app/screens/home/components/carousel.dart';
import 'package:pharmacy_app/screens/home/components/partner_group_section.dart';
import 'package:pharmacy_app/screens/home/components/category_grid_section.dart';
import 'package:pharmacy_app/screens/home/components/product_group_section.dart';
import 'package:pharmacy_app/utils/constants.dart';
import 'package:pharmacy_app/common/widgets/custom_icons.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // late double _height;
  late double _width;
  late TextEditingController _textEditingController;
  // List<String> carouselUrls = [
  //   "https://prod.aaw.com/media/weltpixel/owlcarouselslider/images/l/i/livs_promotion_40_hero_banner-desktop_1400px_x_400px_1080_x_648_px....jpg",
  //   "https://prod.aaw.com/media/weltpixel/owlcarouselslider/images/k/b/kb_hero_banners-03.png",
  //   "https://prod.aaw.com/media/weltpixel/owlcarouselslider/images/6/0/60_discount_-_hero_banner_mobile-01.jpg",
  //   "https://prod.aaw.com/media/weltpixel/owlcarouselslider/images/4/0/40_roc_hero_banner-desktop-01.jpg",
  //   "https://prod.aaw.com/media/weltpixel/owlcarouselslider/images/h/e/hero_banner_desk2-02.jpg",
  //   "https://prod.aaw.com/media/weltpixel/owlcarouselslider/images/h/e/hero_banner_desk2-04.jpg"
  // ];

  List<String> carouselUrls = [
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTn9v27inlsoexr83Ia_Im6xyeSExvkXB9l25alnB3zuTdv-OrCo0Vl5cO71VfED-bsfu0&usqp=CAU",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ9xQdpPqXLA5VTDct0k1Ef5uHlt89wqRDFeA&s",
    "https://img.pikbest.com/png-images/sale-banner-template-design-big-sale-special-discount-promotion-vector-graphic-element_1509384.png!w700wp",
    "https://d1csarkz8obe9u.cloudfront.net/posterpreviews/pharmacy-banner-ad-design-template-8e23455a9d48d42f60549789a31d651b_screen.jpg?ts=1698459277"

    // "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfnxoa5CvKG-A6bOnBrCQTfxtQvSOC6S9p28QGIHqwApEoTZt4cRPOLKVg6snhDjLPwMc&usqp=CAU",
  ];

  late ScrollController _scrollController;
  late ScrollController _bottomScrollController;

  String selectedLocation = "-------";

  Map<String, List<String>> allLocations = {
    "Hawally": [
      "Al Bida'a",
      "Anjafa",
      "Bayan",
      "Hawally",
      "Hitteen",
      "Jabriya",
      "Messila",
      "Mishref",
      "Mubarak Al-Abdullah",
      "Nugra",
      "Rumaithiya",
      "Salam",
      "Salmiya (Block 1 to 9)",
      "Salmiya (Block 10, 11, 12)",
      "Salwa",
      "Shaab",
      "Shuhada",
      "Siddiq",
      "South Surra",
      "Zahra",
    ],
    "Kuwait City (Capital)": [
      "Abdullah Al-Salem",
      "Adailiya",
      "Airport District",
      "Al Asimah",
      "Al Nahda",
      "Bneid Al Qar",
      "Daiya",
      "Dasma",
      "Dasman",
      "Doha",
      "Doha Port",
      "Faiha",
      "Ghornata",
      "Jaber Al Ahmad",
      "Kaifan",
      "Khaldiya",
      "Kuwait City",
      "Mansouriya",
      "Mirqab",
      "Nahda",
      "North West Sulaibikhat",
      "Nuzha",
      "Qadsiya",
      "Qibla",
      "Qortuba",
      "Rawda",
      "Salhiya",
      "Sawabir",
      "Shamiya",
      "Sharq",
      "Shuwaikh",
      "Shuwaikh Industrial Area",
      "ShuwaikhPort",
      "Sulaibikhat",
      "Sulaibiya",
      "Surra",
      "Yarmouk",
    ],
    "Mubarak Al-Kabir": [
      "Abu Ftaira",
      "Abu Hasaniya",
      "Adan",
      "Al-Masayel",
      "Al-Qurain",
      "Al-Qusour",
      "Fnaitess",
      "Mubarak Al-Kabir",
      "Sabah Al-Salem",
      "Sabhan Industrial Area",
    ],
    "Ahmadi": [
      "Abu Halifa",
      "Al-Ahmadi",
      "Ali Sabah Al Salem ( Um Al Hayman)",
      "Bar Al Ahmadi",
      "Daher",
      "Egaila",
      "Fahad Al Ahmed",
      "Fahaheel",
      "Fintas",
      "Hadiya",
      "Jaber Al Ali",
      "Jilei'a",
      "Mahboula",
      "Mangaf",
      "Riqqa",
      "Sabahiya",
    ],
    "Farwaniya": [
      "Al-Rai",
      "Andalous",
      "Ardhiya",
      "Ardiya Industrial Area",
      "Ardiya Small Industrial",
      "Ashbeliah",
      "Dhajeej",
      "Farwaniya",
      "Ferdous",
      "Jeleeb Al-Shuyoukh",
      "Khaitan",
      "Omariya",
      "Rabiya",
      "Reggai",
      "Rehab",
      "Sabah Al-Nasser",
      "West Abdullah Al-Mubarak",
    ],
    "Al Jahra": [
      "Amghara Industrial Area",
      "Bar Jahra",
      "Jahra - Al Naeem",
      "Jahra - Jahra Area",
      "Jahra - Nasseem",
      "Jahra - Oyoun",
      "Jahra - Qasr",
      "Jahra - Saad Al Abdullah",
      "Jahra - Taima",
      "Jahra - Waha",
      "Jahra Qairawan - South Doha",
      "Kabad",
    ],
  };
  List<String> mainLocations = [
    "Hawally",
    "Kuwait City (Capital)",
    "Mubarak Al-Kabir",
    "Ahmadi",
    "Farwaniya",
    "Al Jahra"
  ];
  List<Product> onlineExclusiveOffers = [];
  List<Product> newArrivals = [];
  List<Product> specificBrand = [];

  @override
  void initState() {
    _textEditingController = TextEditingController();
    _scrollController = ScrollController();
    _bottomScrollController = ScrollController();

    onlineExclusiveOffers = Provider.of<ProductProvider>(context, listen: false)
        .onlineExclusiveOffers;
    newArrivals =
        Provider.of<ProductProvider>(context, listen: false).newArrivals;
    specificBrand =
        Provider.of<ProductProvider>(context, listen: false).specificBrand;

    super.initState();
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    _scrollController.dispose();
    _bottomScrollController.dispose();
    super.dispose();
  }

  List<String> items = ["jabriya", "Hawalli", "Ismaya"];
  String dropDownVal = "jabriya";
  @override
  Widget build(BuildContext context) {
    // _height = MediaQuery.of(context).size.height;
    _width = MediaQuery.of(context).size.width;
    // print("The selected location is ${selectedLocation}");

    const int maxLocationLength = 17;
    String truncatedLocation = selectedLocation.length > maxLocationLength
        ? '${selectedLocation.substring(0, maxLocationLength)}...'
        : selectedLocation;

    return Container(
      color: AppConstants.greenColor,
      child: SafeArea(
        child: Scaffold(
            body: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              Container(
                height: 150,
                width: _width,
                decoration: const BoxDecoration(
                    color: AppConstants.greenColor,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(18),
                        bottomRight: Radius.circular(18))),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              // StripeService.instance.makePayment(context);
                            },
                            child: CircleAvatar(
                              radius: 24,
                              backgroundColor: AppConstants.whiteColor,
                              // backgroundImage: AssetImage(AppConstants.logo),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.asset(AppConstants.logo)),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: _width * 0.4,
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Hello Murtaza",
                                    style: AppConstants.headingWhite),
                                Text(
                                  "Don't forget to take good care of your health!",
                                  style: AppConstants.subHeadingWhite,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                  backgroundColor: Colors.grey[200],
                                  useSafeArea: true,
                                  isScrollControlled: true,
                                  context: context,
                                  builder: (context) =>
                                      //  StatefulBuilder(builder:
                                      //         (BuildContext context,
                                      //             StateSetter setState) {
                                      FractionallySizedBox(
                                          heightFactor: 0.9,
                                          child: SingleChildScrollView(
                                            child: Column(
                                              children: [
                                                const SizedBox(height: 10),
                                                const Center(
                                                  child: Text(
                                                    "Select Delivery Area",
                                                    style: AppConstants.h1Bold,
                                                  ),
                                                ),
                                                const SizedBox(height: 10),
                                                Container(
                                                  height: 50,
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.9,
                                                  // padding: const EdgeInsets.only(left: 4),
                                                  decoration: BoxDecoration(
                                                      border: Border.all(
                                                          color: AppConstants
                                                              .lightBlackColor),
                                                      color: AppConstants
                                                          .whiteColor,
                                                      borderRadius:
                                                          const BorderRadius
                                                              .all(
                                                              Radius.circular(
                                                                  8))),
                                                  child: TextField(
                                                    // showCursor: true,

                                                    style: const TextStyle(
                                                      color: AppConstants
                                                          .blackColor,
                                                    ),
                                                    onTap: () {},
                                                    onChanged: (val) {},
                                                    textAlign:
                                                        TextAlign.justify,
                                                    textAlignVertical:
                                                        TextAlignVertical.top,
                                                    controller:
                                                        _textEditingController,
                                                    decoration:
                                                        const InputDecoration(
                                                      focusedBorder: OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius
                                                                      .circular(
                                                                          8)),
                                                          borderSide: BorderSide(
                                                              color: AppConstants
                                                                  .greenColor)),
                                                      contentPadding:
                                                          EdgeInsets.all(10),
                                                      border: InputBorder.none,
                                                      focusColor:
                                                          Colors.transparent,
                                                      alignLabelWithHint: true,
                                                      hintText:
                                                          'Enter your City',
                                                      hintStyle: TextStyle(
                                                        color: AppConstants
                                                            .lightBlackColor,
                                                        fontSize: 15,
                                                        // fontWeight: FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 20,
                                                ),
                                                SizedBox(
                                                  height: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.6,
                                                  child: Scrollbar(
                                                    controller:
                                                        _bottomScrollController,
                                                    thickness: 12,
                                                    thumbVisibility: true,
                                                    interactive: true,
                                                    radius:
                                                        const Radius.circular(
                                                            5),
                                                    child: ListView.builder(
                                                        controller:
                                                            _bottomScrollController,
                                                        // shrinkWrap: true,
                                                        itemCount: mainLocations
                                                            .length,
                                                        itemBuilder:
                                                            (context, index) {
                                                          return Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  allLocations.containsKey(
                                                                          mainLocations[
                                                                              index])
                                                                      ? mainLocations[
                                                                          index]
                                                                      : "",
                                                                  style: AppConstants
                                                                      .h2Normal
                                                                      .copyWith(
                                                                          color:
                                                                              AppConstants.lightBlackColor),
                                                                ),
                                                                const SizedBox(
                                                                  height: 10,
                                                                ),
                                                                ...List.generate(
                                                                    allLocations[mainLocations[
                                                                            index]]!
                                                                        .length,
                                                                    (subIndex) {
                                                                  List<String>
                                                                      subLocations =
                                                                      allLocations[
                                                                              mainLocations[index]] ??
                                                                          [];
                                                                  return GestureDetector(
                                                                    onTap: () {
                                                                      setState(
                                                                          () {
                                                                        selectedLocation =
                                                                            subLocations[subIndex];
                                                                      });
                                                                      Navigator.pop(
                                                                          context);
                                                                    },
                                                                    child:
                                                                        Padding(
                                                                      padding: const EdgeInsets
                                                                          .all(
                                                                          8.0),
                                                                      child:
                                                                          Text(
                                                                        subLocations[
                                                                            subIndex],
                                                                        style: AppConstants
                                                                            .subHeadingBlackBold,
                                                                      ),
                                                                    ),
                                                                  );
                                                                })
                                                              ],
                                                            ),
                                                          );
                                                        }),
                                                  ),
                                                )
                                              ],
                                            ),
                                          )));
                            },
                            child: Container(
                              height: 40,
                              // width: _width * 0.35
                              // width: 150,
                              decoration: BoxDecoration(
                                  color: AppConstants.orangeColor,
                                  borderRadius: BorderRadius.circular(12)),
                              child: Row(
                                children: [
                                  const Padding(
                                    padding:
                                        EdgeInsets.only(left: 4.0, right: 4),
                                    child: Icon(
                                      CustomIcons.location,
                                      color: AppConstants.whiteColor,
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Deliver To",
                                        style: AppConstants.subHeadingWhite
                                            .copyWith(fontSize: 12),
                                      ),

                                      Expanded(
                                        child: Text(
                                          truncatedLocation,
                                          style: AppConstants.headingWhite
                                              .copyWith(
                                                  fontSize: 12,
                                                  letterSpacing: 1,
                                                  fontWeight: FontWeight.w400),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),

                                      // SizedBox(
                                      //   height: 20,
                                      //   child: DropdownButton(
                                      //       // key: ,
                                      //       icon: const Padding(
                                      //         padding: EdgeInsets.only(left: 15.0),
                                      //         child: Icon(
                                      //           Icons
                                      //               .arrow_drop_down_circle_outlined,
                                      //           color: AppConstants.whiteColor,
                                      //           size: 20,
                                      //         ),
                                      //       ),
                                      //       // icon: const SizedBox(
                                      //       //   height: 10,
                                      //       //   width: 25,
                                      //       // ),
                                      //       dropdownColor: AppConstants.orangeColor,
                                      //       value: dropDownVal,
                                      //       alignment: Alignment.bottomLeft,
                                      //       items: items.map((String items) {
                                      //         return DropdownMenuItem(
                                      //           value: items,
                                      //           child: Text(items,
                                      //               style: AppConstants.headingWhite
                                      //                   .copyWith(
                                      //                       fontSize: 12,
                                      //                       letterSpacing: 1,
                                      //                       fontWeight:
                                      //                           FontWeight.w400)),
                                      //         );
                                      //       }).toList(),
                                      //       onChanged: (String? newVal) {
                                      //         setState(() {
                                      //           dropDownVal = newVal!;
                                      //         });
                                      //       }),
                                      // ),
                                    ],
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(
                                        top: 8.0, left: 8, right: 4, bottom: 8),
                                    child: Center(
                                      child: Icon(
                                        Icons.arrow_drop_down_circle_outlined,
                                        color: AppConstants.whiteColor,
                                        size: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      height: 50,
                      width: MediaQuery.of(context).size.width * 0.92,
                      padding: const EdgeInsets.only(top: 4, left: 8),
                      decoration: const BoxDecoration(
                          color: AppConstants.whiteColor,
                          borderRadius: BorderRadius.all(Radius.circular(12))),
                      child: TextField(
                        // showCursor: true,
                        style: const TextStyle(
                          color: AppConstants.blackColor,
                        ),
                        onTap: () {
                          // setState(() {
                          //   isTapped = true;
                          // });
                        },
                        textAlign: TextAlign.justify,
                        textAlignVertical: TextAlignVertical.top,
                        controller: _textEditingController,
                        decoration: const InputDecoration(
                            contentPadding: EdgeInsets.all(10),
                            border: InputBorder.none,
                            focusColor: Colors.transparent,
                            alignLabelWithHint: true,
                            hintText: 'Search...',
                            hintStyle: TextStyle(
                                color: AppConstants.lightBlackColor,
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                fontStyle: FontStyle.italic),
                            // suffixIcon: isTapped
                            //     ? IconButton(
                            //         onPressed: () {
                            //           setState(() {
                            //             _textEditingController.text = '';
                            //             isTapped = false;
                            //           });
                            //         },
                            //         icon: const Icon(
                            //           MyFlutterApp.cross,
                            //           color: AppConstants.blackColor,
                            //           size: 15,
                            //         ),
                            //       )
                            //     : const SizedBox.shrink(),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 20.0),
                              child: Icon(
                                CustomIcons.search_1,
                                size: 18,
                                color: AppConstants.lightBlackColor,
                              ),
                            )),
                      ),
                    ),
                  ],
                ),
              ),
              CustomCarousel(urls: carouselUrls),
              buttonWithIcon(context, title: "New Arrivals", ontap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const CategorywiseProductsScreen(
                            hasTab: false, title: "New Arrivals")));
              }),
              buttonWithIcon(context,
                  title: "Insurance Application", ontap: () {}),
              ProductGroupSection(
                title: "ONLINE EXCLUSIVE OFFERS",
                products: onlineExclusiveOffers,
              ),
              const SizedBox(
                height: 10,
              ),
              const CategoryGridSection(),
              const SizedBox(
                height: 10,
              ),
              bannerContainer(
                context,
                url:
                    "https://thumbs.dreamstime.com/b/cosmetics-beauty-products-make-up-sale-banner-glowing-neon-background-pink-sparkles-discount-off-promo-advertising-146396111.jpg",
                // "https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcTL_5As3AgvLM9QjsX6T5kk7KurCmBT0jYGE1rnZCJq8M6-J_Ld",
              ),
              const SizedBox(
                height: 10,
              ),
              const PartnerGroupSection(),
              const SizedBox(
                height: 10,
              ),
              bannerContainer(
                context,
                url:
                    "https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcTL_5As3AgvLM9QjsX6T5kk7KurCmBT0jYGE1rnZCJq8M6-J_Ld",
                // "https://thumbs.dreamstime.com/b/cosmetics-beauty-products-make-up-sale-banner-glowing-neon-background-pink-sparkles-discount-off-promo-advertising-146396111.jpg",
              ),
              const SizedBox(
                height: 10,
              ),
              ProductGroupSection(
                title: "CAUDALIE",
                products: specificBrand,
              ),
              const SizedBox(
                height: 10,
              ),
              bannerContainer(context,
                  url:
                      "https://c8.alamy.com/comp/PYA7N4/cosmetic-sale-banner-ads-with-products-in-3d-illustration-on-geometric-background-PYA7N4.jpg"
                  // "https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcTL_5As3AgvLM9QjsX6T5kk7KurCmBT0jYGE1rnZCJq8M6-J_Ld",
                  ),
              const SizedBox(
                height: 10,
              ),
              ProductGroupSection(
                title: "NEW ARRIVALS",
                products: newArrivals,
              ),
              const SizedBox(
                height: 10,
              ),
              const CategoryGridSection(),
            ],
          ),
        )),
      ),
    );
  }
}
