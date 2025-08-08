import 'package:flutter/material.dart';
import 'package:pharmacy_app/provider/category_product_provider.dart';
import 'package:pharmacy_app/utils/constants.dart';
import 'package:provider/provider.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  late ScrollController _scrollController;
  int _currentIndex = 0;
  List<String> filters = ["Brand", "Price"];
  List<String> brands = [
    "MediPharm",
    "VitalHealth",
    "HealthPlus",
    "MediPharm",
    "MedPlus",
    "HealthCo",
    "CareMeds",
    "PharmaLife",
    "Medex",
    "NutriLife",
    "Cenovis",
    "Blackmores",
    "Walmark",
    "Euro",
    " OTC",
    " Pharma",
    " Azyter",
    " Amylase",
    "Dalacin",
    " Esomep",
    "Polygynax",
    "Primolut",
    "Proxeed",
    "Thiotacid",
    "Warimazol",
    "Tulimed",
    "Pharma-Switzerland",
    "Labatec",
    "Pharma",
    "Swiss",
    "Denk",
    "Himalaya"
  ];
  late List<bool> checkboxes;

  double sliderStart = 1.0;
  double sliderEnd = 15.0;

  int? selectedMin;
  int? selectedMax;

  final List<int> prices = List<int>.generate(15, (i) => i + 1); // from 1 to 8
  final List<String> selectedBrands = [];

  @override
  void initState() {
    _scrollController = ScrollController();
    checkboxes = List<bool>.generate(brands.length, (i) => false);
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // print("The checkboxes are ${checkboxes}");
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size(double.infinity, 60),
        child: AppBar(
          elevation: 0,
          backgroundColor: const Color.fromARGB(255, 180, 245, 213),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_outlined,
              color: AppConstants.greenColor,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Text(
            "Filter",
            style: AppConstants.h1Bold.copyWith(letterSpacing: 1),
          ),
          actions: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
              child: GestureDetector(
                onTap: () {},
                child: Text(
                  "Clear",
                  style: AppConstants.subHeadingBlack.copyWith(
                      fontSize: 14,
                      color: AppConstants.greenColor,
                      letterSpacing: 1),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.85,
              child: Row(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width * 0.35,
                    alignment: Alignment.topCenter,
                    color: AppConstants.whiteColor,
                    child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: filters.length,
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
                                      filters[index],
                                      style: _currentIndex == index
                                          ? AppConstants.subHeadingBlack
                                              .copyWith(
                                                  color:
                                                      AppConstants.orangeColor,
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
          ),
          InkWell(
            onTap: () {
              Provider.of<CategoryProductProvider>(context, listen: false)
                  .filterSubCategory(
                      brandNames: selectedBrands,
                      minPrice: selectedMin ?? 1,
                      maxPrice: selectedMax ?? 15);
              Navigator.pop(context);
            },
            child: Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              color: AppConstants.greenColor,
              alignment: Alignment.center,
              child: Text(
                "Apply",
                style: AppConstants.h1Normal
                    .copyWith(color: AppConstants.whiteColor, letterSpacing: 1),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    return IndexedStack(
      index: _currentIndex,
      children: [
        ListView.builder(
            itemCount: brands.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(
                  left: 8.0,
                  bottom: 8,
                ),
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                      color: AppConstants.whiteColor,
                      borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          brands[index],
                          style: AppConstants.headingBlack.copyWith(
                              letterSpacing: 1,
                              fontSize: 13,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                      Checkbox.adaptive(
                          value: checkboxes[index],
                          side: const BorderSide(color: Colors.grey),
                          checkColor: AppConstants.whiteColor,
                          activeColor: AppConstants.greenColor,
                          onChanged: (isSelected) {
                            setState(() {
                              checkboxes[index] = isSelected ?? false;

                              if (checkboxes[index]) {
                                selectedBrands.add(brands[index]);
                              } else {
                                selectedBrands.remove(brands[index]);
                              }
                            });
                          })
                    ],
                  ),
                ),
              );
            }),

        SizedBox(
          height: 300,
          child: Column(
            children: [
              RangeSlider(
                activeColor: AppConstants.blackColor,
                values: RangeValues(sliderStart, sliderEnd),
                labels:
                    RangeLabels(sliderStart.toString(), sliderEnd.toString()),
                onChanged: (value) {
                  setState(() {
                    sliderStart = value.start;
                    sliderEnd = value.end;

                    selectedMin = sliderStart.toInt();
                    selectedMax = sliderEnd.toInt();
                  });
                },
                min: 1.0,
                max: 15.0,
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Min Price Dropdown
                    Container(
                      height: 40,
                      // width: 60,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          color: AppConstants.whiteColor,
                          border: Border.all(color: AppConstants.blackColor),
                          borderRadius: BorderRadius.circular(8)),
                      child: DropdownButton<int>(
                        hint: const Text(
                          "Min",
                          style: AppConstants.subHeadingBlack,
                        ),
                        value: selectedMin,
                        dropdownColor: Colors.white,
                        alignment: Alignment.bottomCenter,
                        underline: const SizedBox.shrink(),
                        iconSize: 18,
                        items: prices
                            .map(
                              (price) => DropdownMenuItem<int>(
                                value: price,
                                child: Text('$price'),
                              ),
                            )
                            .toList(),
                        onChanged: (newMin) {
                          setState(() {
                            selectedMin = newMin;
                            sliderStart = double.parse(selectedMin.toString());
                            // Reset max price if it's invalid for the new min value
                            if (selectedMax != null &&
                                selectedMax! <= selectedMin!) {
                              selectedMax = null;
                              sliderEnd = 15;
                            }
                          });
                        },
                      ),
                    ),

                    const SizedBox(width: 8),

                    const Text("to", style: AppConstants.headingBlack),

                    const SizedBox(width: 8),

                    // Max Price Dropdown
                    Container(
                      height: 40,
                      // width: 60,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          color: AppConstants.whiteColor,
                          border: Border.all(color: AppConstants.blackColor),
                          borderRadius: BorderRadius.circular(8)),
                      child: DropdownButton<int>(
                        hint: const Text(
                          "Max",
                          style: AppConstants.subHeadingBlack,
                        ),
                        value: selectedMax,
                        iconSize: 18,
                        dropdownColor: Colors.white,
                        alignment: Alignment.bottomCenter,
                        underline: const SizedBox.shrink(),
                        items: prices
                            .where((price) =>
                                selectedMin == null || price > selectedMin!)
                            .map(
                              (price) => DropdownMenuItem<int>(
                                value: price,
                                child: Text('$price'),
                              ),
                            )
                            .toList(),
                        onChanged: (newMax) {
                          setState(() {
                            selectedMax = newMax;
                            sliderEnd = double.parse(newMax.toString());
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 8),

                    const Text(
                      "KD",
                      style: AppConstants.headingBlack,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),

        // ...List.generate(8, (int index) {
        //   return Center(
        //     child: Text("Index is ${index}"),
        //   );
        // }),
      ],
    );
  }
}
