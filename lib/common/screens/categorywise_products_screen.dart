// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pharmacy_app/common/widgets/filter_button.dart';
import 'package:pharmacy_app/common/widgets/product_grid_section.dart';
import 'package:pharmacy_app/common/widgets/sort_selection_widget.dart';
import 'package:pharmacy_app/model/subcategory_model.dart';
import 'package:pharmacy_app/provider/category_product_provider.dart';

import 'package:pharmacy_app/utils/constants.dart';
import 'package:provider/provider.dart';

enum SortOption { highToLow, lowToHigh, newArrival, onSale, featured }

class CategorywiseProductsScreen extends StatefulWidget {
  final String title;
  final bool hasTab;

  const CategorywiseProductsScreen({
    super.key,
    required this.title,
    this.hasTab = true,
  });

  @override
  State<CategorywiseProductsScreen> createState() =>
      _CategorywiseProductsScreenState();
}

class _CategorywiseProductsScreenState
    extends State<CategorywiseProductsScreen> {
  late ScrollController _scrollController;
  int _currentIndex = 0;
  late List<bool> sortChecks;
  bool isHighToLowSelected = false;
  bool isLowToHighSelected = false;
  bool isNewArrivalSelected = false;
  bool isOnSaleSelected = false;
  bool isFeaturedSelected = false;

  SortOption? _selectedOption;
  @override
  void initState() {
    _scrollController = ScrollController();
    sortChecks = List<bool>.generate(4, (i) => false);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CategoryProductProvider>(context, listen: false).init();
    });
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void onSortOrderChanged(
      {required bool isHighToLow,
      required bool isLowToHigh,
      required bool isOnSale,
      required bool isNewArrival,
      required bool isFeatured}) {
    // setState(() {
    if (isHighToLow) {
      isHighToLowSelected = true;
      isLowToHighSelected = false;
      isFeaturedSelected = false;
      isNewArrivalSelected = false;
      isOnSaleSelected = false;

      _selectedOption = SortOption.highToLow;
    } else if (isLowToHigh) {
      isLowToHighSelected = true;
      isHighToLowSelected = false;
      isFeaturedSelected = false;
      isNewArrivalSelected = false;
      isOnSaleSelected = false;

      _selectedOption = SortOption.lowToHigh;
    } else if (isNewArrival) {
      isNewArrivalSelected = true;
      isHighToLowSelected = false;
      isLowToHighSelected = false;
      isFeaturedSelected = false;
      isOnSaleSelected = false;

      _selectedOption = SortOption.newArrival;
    } else if (isOnSale) {
      isOnSaleSelected = true;
      isHighToLowSelected = false;
      isLowToHighSelected = false;
      isFeaturedSelected = false;
      isNewArrivalSelected = false;

      _selectedOption = SortOption.onSale;
    } else if (isFeatured) {
      isFeaturedSelected = true;
      isHighToLowSelected = false;
      isLowToHighSelected = false;
      isNewArrivalSelected = false;
      isOnSaleSelected = false;

      _selectedOption = SortOption.featured;
    }
    // });
  }

  @override
  Widget build(BuildContext context) {
    // print("The checkboxes are $sortChecks");

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppConstants.whiteColor,
        surfaceTintColor: AppConstants.whiteColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: AppConstants.blackColor,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          widget.title,
          style: AppConstants.h1Bold
              .copyWith(color: AppConstants.orangeColor, letterSpacing: 1),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            widget.hasTab
                ? Consumer<CategoryProductProvider>(
                    builder: (context, value, child) {
                    if (value.filteredSubCategories.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: _buildTabBar(
                          subcategories: value.filteredSubCategories),
                    );
                  })
                : const SizedBox.shrink(),
            Container(
              height: 50,
              color: const Color.fromARGB(255, 180, 245, 213),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  filterButton(
                      icondata: Icons.filter_alt_outlined,
                      title: "Filter By",
                      ontap: () {
                        context.push("/filter");
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) => const FilterScreen()));
                      }),
                  const VerticalDivider(
                    color: Colors.grey,
                    thickness: 1,
                    indent: 10,
                    endIndent: 10,
                  ),
                  filterButton(
                      icondata: Icons.sort_outlined,
                      title: "Sort By",
                      ontap: () {
                        showModalBottomSheet(
                            backgroundColor: AppConstants.whiteColor,
                            isScrollControlled: true,
                            context: context,
                            builder: (context) => StatefulBuilder(builder:
                                    (BuildContext context,
                                        StateSetter setState) {
                                  return FractionallySizedBox(
                                    heightFactor: 0.6,
                                    child: SizedBox(
                                      width: MediaQuery.of(context).size.width,
                                      child: Column(
                                        children: [
                                          const SizedBox(height: 15),
                                          const Center(
                                            child: Text(
                                              "Sort",
                                              style: AppConstants.h1Bold,
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.centerRight,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 18,
                                                      vertical: 8),
                                              child: IconButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  icon: const Icon(
                                                    Icons.close,
                                                    color:
                                                        AppConstants.blackColor,
                                                    size: 24,
                                                  )),
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Divider(
                                            height: 1,
                                            thickness: 2,
                                            color: Colors.grey[300],
                                          ),
                                          Expanded(
                                            child: SizedBox(
                                              // color: Colors.blue,
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.5,
                                              child: SingleChildScrollView(
                                                child: Column(
                                                  children: [
                                                    sortSelectionWidget(
                                                        title: "New Arrivals",
                                                        onChanged:
                                                            (bool? isSelected) {
                                                          if (isSelected ??
                                                              false) {
                                                            setState(() {
                                                              onSortOrderChanged(
                                                                  isHighToLow:
                                                                      false,
                                                                  isLowToHigh:
                                                                      false,
                                                                  isOnSale:
                                                                      false,
                                                                  isNewArrival:
                                                                      true,
                                                                  isFeatured:
                                                                      false);
                                                            });
                                                          }
                                                        },
                                                        checkboxValue:
                                                            isNewArrivalSelected),
                                                    // RadioListTile<SortOption>(
                                                    //   title:
                                                    //       Text("New Arrivals"),
                                                    //   value:
                                                    //       SortOption.newArrival,
                                                    //   groupValue:
                                                    //       _selectedOption,
                                                    //   onChanged:
                                                    //       (SortOption? value) {
                                                    //     setState(() {
                                                    //       _selectedOption =
                                                    //           value;
                                                    //     });
                                                    //   },
                                                    // ),
                                                    Divider(
                                                      height: 2,
                                                      thickness: 1,
                                                      color: Colors.grey[300],
                                                      endIndent: 10,
                                                      indent: 10,
                                                    ),
                                                    sortSelectionWidget(
                                                        title:
                                                            "Price (High to Low)",
                                                        onChanged:
                                                            (bool? isSelected) {
                                                          if (isSelected ??
                                                              false) {
                                                            setState(() {
                                                              onSortOrderChanged(
                                                                  isHighToLow:
                                                                      true,
                                                                  isLowToHigh:
                                                                      false,
                                                                  isOnSale:
                                                                      false,
                                                                  isNewArrival:
                                                                      false,
                                                                  isFeatured:
                                                                      false);
                                                            });
                                                          }
                                                        },
                                                        checkboxValue:
                                                            isHighToLowSelected),

                                                    // RadioListTile<SortOption>(
                                                    //   title:
                                                    //       Text("High to Low"),
                                                    //   value:
                                                    //       SortOption.highToLow,
                                                    //   groupValue:
                                                    //       _selectedOption,
                                                    //   onChanged:
                                                    //       (SortOption? value) {
                                                    //     setState(() {
                                                    //       _selectedOption =
                                                    //           value;
                                                    //     });
                                                    //   },
                                                    // ),

                                                    Divider(
                                                      height: 2,
                                                      thickness: 1,
                                                      color: Colors.grey[300],
                                                      endIndent: 10,
                                                      indent: 10,
                                                    ),
                                                    sortSelectionWidget(
                                                      title:
                                                          "Price (Low to High)",
                                                      onChanged:
                                                          (bool? isSelected) {
                                                        if (isSelected ??
                                                            false) {
                                                          setState(() {
                                                            onSortOrderChanged(
                                                                isHighToLow:
                                                                    false,
                                                                isLowToHigh:
                                                                    true,
                                                                isOnSale: false,
                                                                isNewArrival:
                                                                    false,
                                                                isFeatured:
                                                                    false);
                                                          });
                                                        }
                                                      },
                                                      checkboxValue:
                                                          isLowToHighSelected,
                                                    ),
                                                    // RadioListTile<SortOption>(
                                                    //   title:
                                                    //       Text("Low to High"),
                                                    //   value:
                                                    //       SortOption.lowToHigh,
                                                    //   groupValue:
                                                    //       _selectedOption,
                                                    //   onChanged:
                                                    //       (SortOption? value) {
                                                    //     setState(() {
                                                    //       _selectedOption =
                                                    //           value;
                                                    //     });
                                                    //   },
                                                    // ),
                                                    Divider(
                                                      height: 2,
                                                      thickness: 1,
                                                      color: Colors.grey[300],
                                                      endIndent: 10,
                                                      indent: 10,
                                                    ),

                                                    sortSelectionWidget(
                                                        title: "On Sale",
                                                        onChanged:
                                                            (bool? isSelected) {
                                                          if (isSelected ??
                                                              false) {
                                                            setState(() {
                                                              onSortOrderChanged(
                                                                  isHighToLow:
                                                                      false,
                                                                  isLowToHigh:
                                                                      false,
                                                                  isOnSale:
                                                                      true,
                                                                  isNewArrival:
                                                                      false,
                                                                  isFeatured:
                                                                      false);
                                                            });
                                                          }
                                                        },
                                                        checkboxValue:
                                                            isOnSaleSelected),
                                                    // RadioListTile<SortOption>(
                                                    //   title: Text("On Sale"),
                                                    //   value: SortOption.onSale,
                                                    //   groupValue:
                                                    //       _selectedOption,
                                                    //   onChanged:
                                                    //       (SortOption? value) {
                                                    //     setState(() {
                                                    //       _selectedOption =
                                                    //           value;
                                                    //     });
                                                    //   },
                                                    // ),
                                                    Divider(
                                                      height: 2,
                                                      thickness: 1,
                                                      color: Colors.grey[300],
                                                      endIndent: 10,
                                                      indent: 10,
                                                    ),
                                                    sortSelectionWidget(
                                                        title: "Featured",
                                                        onChanged:
                                                            (bool? isSelected) {
                                                          if (isSelected ??
                                                              false) {
                                                            setState(() {
                                                              onSortOrderChanged(
                                                                  isHighToLow:
                                                                      false,
                                                                  isLowToHigh:
                                                                      false,
                                                                  isOnSale:
                                                                      false,
                                                                  isNewArrival:
                                                                      false,
                                                                  isFeatured:
                                                                      true);
                                                            });
                                                          }
                                                        },
                                                        checkboxValue:
                                                            isFeaturedSelected),

                                                    // RadioListTile<SortOption>(
                                                    //   title: const Text(
                                                    //       "Featured"),
                                                    //   value:
                                                    //       SortOption.featured,
                                                    //   groupValue:
                                                    //       _selectedOption,
                                                    //   onChanged:
                                                    //       (SortOption? value) {
                                                    //     setState(() {
                                                    //       _selectedOption =
                                                    //           value;
                                                    //     });
                                                    //   },
                                                    // ),

                                                    Divider(
                                                      height: 2,
                                                      thickness: 1,
                                                      color: Colors.grey[300],
                                                      endIndent: 10,
                                                      indent: 10,
                                                    ),
                                                    // sortSelectionWidget(
                                                    //     title: "Top Seller",
                                                    //     onChanged:
                                                    //         (bool? isSelected) {
                                                    //       setState(() {
                                                    //         sortChecks[3] =
                                                    //             isSelected ??
                                                    //                 false;
                                                    //       });
                                                    //     },
                                                    //     checkboxValue:
                                                    //         sortChecks[3]),
                                                    // Divider(
                                                    //   height: 2,
                                                    //   thickness: 1,
                                                    //   color: Colors.grey[300],
                                                    //   endIndent: 10,
                                                    //   indent: 10,
                                                    // ),
                                                    const SizedBox(
                                                      height: 20,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              Provider.of<CategoryProductProvider>(
                                                      context,
                                                      listen: false)
                                                  .sortSubCategory(
                                                      _selectedOption);
                                              Navigator.pop(context);
                                            },
                                            child: Container(
                                              height: 50,
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.9,
                                              decoration: BoxDecoration(
                                                  color:
                                                      AppConstants.greenColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12)),
                                              alignment: Alignment.center,
                                              child: Text(
                                                "Apply",
                                                style: AppConstants.h1Normal
                                                    .copyWith(
                                                        color: AppConstants
                                                            .whiteColor,
                                                        letterSpacing: 1),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                }));
                      })
                ],
              ),
            ),
            Consumer<CategoryProductProvider>(builder: (context, value, child) {
              if (value.filteredSubCategories.isEmpty) {
                return const Center(
                  child: CircularProgressIndicator.adaptive(),
                );
              }
              return _buildTabContent(
                  subCategories: value.filteredSubCategories);
            })
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar({required List<Subcategory> subcategories}) {
    return SizedBox(
      height: 40,
      child: ListView(
        // controller: _scrollController2,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        children: [
          ...subcategories.asMap().entries.map((ele) {
            int index = ele.key;
            return _buildTabItem2(index, ele.value.name);
          }),

          // _buildTabItem2(0, "Antibiotics"),
          // _buildTabItem2(1, 'Anti Inflammatory'),
          // _buildTabItem2(2, 'Eye + Ear Medicine'),
          // _buildTabItem2(3, 'Gallstones'),
          // _buildTabItem2(4, 'Liver Aid'),
          // _buildTabItem2(5, 'Parasitic Worms Infection'),
          // _buildTabItem2(6, 'Gastro Acidity + Heartburn'),
          // _buildTabItem2(7, 'Women-Intimate Health'),

// Reproductive Health + Fertility
// Anti-Epileptic Drugs
// Neuritis
// Hormones
// Urinary
// Uric Acid + Gout
// Pre Surgery Bowel Cleansing
// Dopamine Receptor Agonists
        ],
      ),
    );
  }

  Widget _buildTabItem2(int index, String label) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Container(
          height: 50,
          // margin: const EdgeInsets.all(4),
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            color: _currentIndex == index
                ? AppConstants.lightGreenColor
                : AppConstants.whiteColor,
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(label,
                style: AppConstants.subHeadingWhiteBold
                    .copyWith(color: AppConstants.greenColor)),
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent({required List<Subcategory> subCategories}) {
    return IndexedStack(
      index: _currentIndex,
      children: [
        // ...List.generate(8, (int index) {
        //   return ProductGridSection(products: );
        //   // const SubcategoryProductScreen(
        //   //     categoryId: "", subCategoryId: "");
        // }),

        ...subCategories.map((subcategory) {
          return ProductGridSection(products: subcategory.products);
        }),
      ],
    );
  }
}
