import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pharmacy_app/common/screens/categorywise_products_screen.dart';
import 'package:pharmacy_app/utils/constants.dart';
import 'package:pharmacy_app/common/widgets/custom_icons.dart';

class AllCategoryScreen extends StatefulWidget {
  const AllCategoryScreen({super.key});

  @override
  State<AllCategoryScreen> createState() => _AllCategoryScreenState();
}

class _AllCategoryScreenState extends State<AllCategoryScreen> {
  late double _height;
  late double _width;

  late TextEditingController _textEditingController;
  late ScrollController _scrollController;
  int _currentIndex = 0;

  List<String> mainCategories = [
    "Brands",
    "New Arrivals",
    "Medications",
    "Home Health Care",
    "Vitamins & Supplements",
    "Personal Care",
    "Skin Care",
    "Mom & Baby",
    "Beauty Care",
    "Korean Shop",
  ];

  Map<String, List<String>> allCategories = {
    "Medications": [
      "Specialty Medicines",
      "Shop By Concern",
      "Topical Medication",
      "Self Medications",
      "Kids Health"
    ],
    "Home HealthCare": [
      "First Aid + Disposables",
      "Family Planning",
      "Medical Equipment + Health Monitors",
      "Digestive Care",
      "Slimming Shapewear"
    ],
    "Vitamins & Supplements": [
      "Vitamins",
      "Supplements",
      "Healthy Food",
      "Weight Loss",
      "Kids Vitamins & Supplements"
    ],
    "Personal Care": [
      "Dental Care",
      "Body Care",
      "Feminine Care",
      "Hair Care",
      "Men Care",
      "Foot Care",
      "Senior Care",
    ],
    "Skin Care": [
      "Skin Care By Concern",
      "Moisturizers",
      "Serum",
      "Cleansers",
      "Hand + Body",
      "Sun Care",
      "Skin Tech Tools",
      "Masks"
    ],
    "Mom & Baby": [
      "Baby Feeding",
      "Baby Changetime",
      "Bathing + Care",
      "Kids Health",
      "Baby Skin Care",
      "Mommy Care"
    ],
    "Beauty Care": [
      "Nail Care",
      "Makeup + Accessories",
      "Makeup Brushes",
      "Contact Lenses + Solution",
      "Eye Lashes + Lash Glue"
    ]
  };

  // "Antibiotics",
  // "Anti Inflammatory",
  // "Eye + Ear Medicine",
  // "Gallstones",
  // "Liver Aid",
  // "Parasitic Worms Infection",
  // "Gastro Acidity + Heartburn",
  // "Women-Intimate Health",
  // "Reproductive Health + Fertility",
  // "Anti-Epileptic Drugs",
  // "Neuritis",
  // "Hormones",
  // "Urinary",
  // "Uric Acid + Gout",
  // "Pre Surgery Bowel Cleansing",
  // "Dopamine Receptor Agonists",
//  "Shop By Concern":[

// 	"Joints + Muscles + Bones",
// 	"Headache + Pain Killer",
// 	"Migraines",
// 	"Stomach + Bowel",
// 	"Diabetes",
// 	"Blood Pressure",
// 	"Blood Thinners",
// 	"Heart Disease",
// 	"Asthma",
// 	"Anemia",
// 	"Cholesterol",
// 	"Iron Deficiency",
// 	"Nausea + Vomiting",
// 	"Hemorrhoids + Piles",
// 	"Prostate",
// 	"Menopause",
// 	"Antifungal",
// 	"Breast Cancer",
// 	"Swollen Enlarged Veins",
// 	"Diabetes Care",

//  ]
// ,
//  "Topical Medication":[
// 	"Eye + Ear Medicine",
// 	"Acne",
// 	"Topical Pain Relief",
// 	"Teething Gels",
// 	"Antibiotics",
// 	"Eczema",
// 	"Hydrating Oils",
// 	"Scars",
// 	"Wart Removal",
// 	"Depigmentation",
//  ],
//  "Self Medications",
//  "Kids Health"

// 	Anti Lice
// 	Kids Medicines
// 	Kids Vitamins

//     },
//     "Home Health Care": {"": []},
//     "Vitamins & Supplements": {"": []},
//     "Personal Care": {"": []},
//     "Skin Care": {"": []},
//     "Mom & Baby": {"": []},
//     "Beauty Care": {"": []},
//     "Korean Shop": {"": []},
//   };

  @override
  void initState() {
    _textEditingController = TextEditingController();
    _scrollController = ScrollController();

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
    _height = MediaQuery.of(context).size.height;
    _width = MediaQuery.of(context).size.width;
    return Scaffold(
        body: SingleChildScrollView(
            controller: _scrollController,
            child: Column(children: [
              Container(
                height: _height * 0.15, //150,
                width: _width,
                decoration: const BoxDecoration(
                    color: AppConstants.greenColor,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(18),
                        bottomRight: Radius.circular(18))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: 50,
                      width: MediaQuery.of(context).size.width * 0.92,
                      padding: const EdgeInsets.only(top: 4, left: 8),
                      decoration: const BoxDecoration(
                          color: AppConstants.whiteColor,
                          borderRadius: BorderRadius.all(Radius.circular(16))),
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
                                fontWeight: FontWeight.w600,
                                fontStyle: FontStyle.italic),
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
                    const SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.85,
                child: Row(
                  children: [
                    Container(
                      width: _width * 0.35,
                      alignment: Alignment.topCenter,
                      color: AppConstants.whiteColor,
                      child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: mainCategories.length,
                          scrollDirection: Axis.vertical,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _currentIndex = index;
                                });
                              },
                              child: Container(
                                color: _currentIndex == index
                                    ? Colors.grey[200]
                                    : Colors.white,
                                alignment: Alignment.centerLeft,
                                height: 60,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    _currentIndex == index
                                        ? const VerticalDivider(
                                            width: 5,
                                            thickness: 10,
                                            color: AppConstants.greenColor,
                                          )
                                        : const SizedBox.shrink(),
                                    SizedBox(
                                      width: _currentIndex == index ? 8 : 12,
                                    ),
                                    Expanded(
                                      child: Text(
                                        mainCategories[index],
                                        style: _currentIndex == index
                                            ? AppConstants.subHeadingBlack
                                                .copyWith(
                                                    color: AppConstants
                                                        .orangeColor,
                                                    fontSize: 14)
                                            : AppConstants.subHeadingBlack
                                                .copyWith(
                                                    color: AppConstants
                                                        .lightBlackColor,
                                                    fontSize: 14),
                                        maxLines: 2,
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                    ),
                    Expanded(
                      child: Container(
                        child: _buildTabContent(),
                      ),
                    ),
                  ],
                ),
              ),
            ])));
  }

  Widget _buildTabContent() {
    return IndexedStack(
      index: _currentIndex,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 50),
          child: InkWell(
            onTap: () {},
            child: Container(
              height: 50,
              color: AppConstants.greenColor,
              alignment: Alignment.center,
              child: Text(
                "View All",
                style: AppConstants.h1Normal
                    .copyWith(color: AppConstants.whiteColor, letterSpacing: 1),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 100),
          child: InkWell(
            onTap: () {},
            child: Container(
              height: 50,
              color: AppConstants.greenColor,
              alignment: Alignment.center,
              child: Text(
                "View All",
                style: AppConstants.h1Normal
                    .copyWith(color: AppConstants.whiteColor, letterSpacing: 1),
              ),
            ),
          ),
        ),
        ...allCategories.entries.map((ele) => ListView.builder(
            itemCount: ele.value.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(
                  left: 8.0,
                  bottom: 8,
                ),
                child: Container(
                  // height: 60,
                  decoration: BoxDecoration(
                      color: AppConstants.whiteColor,
                      borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          ele.value[index],
                          style: AppConstants.headingBlack.copyWith(
                              letterSpacing: 1,
                              fontSize: 13,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          // below also works but its also slow like normal navigator
                          // context.push(
                          //     "/allcategory/category?title=${ele.value[index]}");
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      CategorywiseProductsScreen(
                                        title: categories[index],
                                      )));
                        },
                        child: Text(
                          "View All",
                          style: AppConstants.subHeadingBlack.copyWith(
                              color: AppConstants.lightBlackColor,
                              fontSize: 12),
                        ),
                      )
                    ],
                  ),
                ),
              );
            })),

        // ...List.generate(8, (int index) {
        //   return Center(
        //     child: Text("Index is $index"),
        //   );
        // }),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 100),
          child: InkWell(
            onTap: () {},
            child: Container(
              height: 50,
              color: AppConstants.greenColor,
              alignment: Alignment.center,
              child: Text(
                "View All",
                style: AppConstants.h1Normal
                    .copyWith(color: AppConstants.whiteColor, letterSpacing: 1),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

List<String> categories = [
  "Skin Care By Concern",
  "Moisturizers",
  "Serum",
  "Cleansers",
  "Hand + Body",
  "Sun Care",
  "Skin Tech Tools",
  "Masks"
];





/*

ScrollController _scrollController = ScrollController();
  bool _isSearchBarVisible = true;
  late TextEditingController _textEditingController;

  @override
  void initState() {
    super.initState();
    _textEditingController = TextEditingController();
    // Listen to scroll changes to hide/show search bar.
    _scrollController.addListener(() {
      if (_scrollController.position.userScrollDirection ==
          ScrollDirection.reverse) {
        // When scrolling down, hide the search bar and shrink container.
        if (_isSearchBarVisible) {
          setState(() {
            _isSearchBarVisible = false;
          });
        }
      } else if (_scrollController.position.userScrollDirection ==
          ScrollDirection.forward) {
        // When scrolling up, show the search bar and expand container.
        if (!_isSearchBarVisible) {
          setState(() {
            _isSearchBarVisible = true;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double _width = MediaQuery.of(context).size.width;

    return Scaffold(
        body: CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: AppConstants.greenColor,

          expandedHeight: 150.0, // Total expanded height of the AppBar
          floating: false,
          pinned: true, // Keeps the upper content visible as you scroll
          flexibleSpace: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              // Calculate the shrinking effect
              var shrinkOffset = constraints.biggest.height - kToolbarHeight;
              var shrinkFactor = (shrinkOffset) / 150;

              return FlexibleSpaceBar(
                titlePadding: EdgeInsets.only(
                    left: 8, bottom: 8), // Adjust the title padding
                title: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: AppConstants.whiteColor,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(AppConstants.logo)),
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.4,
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
                        Container(
                          height: 40,
                          width: MediaQuery.of(context).size.width * 0.35,
                          decoration: BoxDecoration(
                              color: AppConstants.orangeColor,
                              borderRadius: BorderRadius.circular(12)),
                          child: Row(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(left: 4.0, right: 4),
                                child: Icon(
                                  CustomIcons.location,
                                  color: AppConstants.whiteColor,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Deliver To",
                                    style: AppConstants.subHeadingWhite
                                        .copyWith(fontSize: 12),
                                  ),
                                  // DropdownButton(
                                  //   value: dropDownVal,
                                  //   items: items.map((String items) {
                                  //     return DropdownMenuItem(
                                  //       value: items,
                                  //       child: Text(items,
                                  //           style: AppConstants.headingWhite
                                  //               .copyWith(
                                  //                   fontSize: 12,
                                  //                   letterSpacing: 1,
                                  //                   fontWeight: FontWeight.w400)),
                                  //     );
                                  //   }).toList(),
                                  //   onChanged: (String? newVal) {
                                  //     setState(() {
                                  //       dropDownVal = newVal!;
                                  //     });
                                  //   },
                                  // ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Opacity(
                      opacity:
                          shrinkFactor, // Shrink based on the scroll factor
                      child: Container(
                        height:
                            shrinkFactor * 50, // Shrink the search bar height
                        width: MediaQuery.of(context).size.width * 0.92,
                        padding: const EdgeInsets.only(top: 4, left: 8),
                        decoration: const BoxDecoration(
                            color: AppConstants.whiteColor,
                            borderRadius:
                                BorderRadius.all(Radius.circular(12))),
                        child: TextField(
                          style: const TextStyle(
                            color: AppConstants.blackColor,
                          ),
                          controller: _textEditingController,
                          decoration: const InputDecoration(
                              contentPadding: EdgeInsets.all(10),
                              border: InputBorder.none,
                              hintText: 'Search...',
                              hintStyle: TextStyle(
                                  color: AppConstants.lightBlackColor,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  fontStyle: FontStyle.italic),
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
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (BuildContext context, int index) {
              return ListTile(
                title: Text('Item #$index'),
              );
            },
            childCount: 50, // Just an example of items to scroll
          ),
        ),
      ],
    ));
  }
}


*/