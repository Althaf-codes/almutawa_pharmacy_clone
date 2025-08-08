import 'package:flutter/material.dart';
import 'package:pharmacy_app/common/widgets/custom_icons.dart';
import 'package:pharmacy_app/common/widgets/product_grid_section.dart';
import 'package:pharmacy_app/model/product_model.dart';
import 'package:pharmacy_app/provider/product_provider.dart';
import 'package:pharmacy_app/screens/search/components/empty_search_suggestion_section.dart';
import 'package:pharmacy_app/utils/constants.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController _textEditingController;
  late ScrollController _scrollController;
  bool isTyped = false;
  List<String> searchSuggestion = [
    "Panadol",
    "Moisturizer",
    "Cream",
    "Vitamin",
    "Flue"
  ];
  List<Product> _products = [];

  @override
  void initState() {
    _textEditingController = TextEditingController();
    _scrollController = ScrollController();

    _products = Provider.of<ProductProvider>(context, listen: false)
        .onlineExclusiveOffers;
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
        backgroundColor: AppConstants.whiteColor,
        body: SingleChildScrollView(
            controller: _scrollController,
            child: Column(children: [
              Container(
                height: MediaQuery.of(context).size.height * 0.15, //150,
                width: MediaQuery.of(context).size.width,
                decoration: const BoxDecoration(
                    color: AppConstants.greenColor,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(18),
                        bottomRight: Radius.circular(18))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const SizedBox(
                          width: 5,
                        ),
                        Container(
                          height: 50,
                          width: MediaQuery.of(context).size.width * 0.75,
                          padding: const EdgeInsets.only(top: 4, left: 8),
                          decoration: const BoxDecoration(
                              color: AppConstants.whiteColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(16))),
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
                            onChanged: (val) {
                              if (_textEditingController
                                  .value.text.isNotEmpty) {
                                setState(() {
                                  isTyped = true;
                                });
                              } else {
                                setState(() {
                                  isTyped = false;
                                });
                              }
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
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _textEditingController.value =
                                  TextEditingValue.empty;
                              isTyped = false;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "CANCEL",
                              style: AppConstants.subHeadingWhite
                                  .copyWith(color: AppConstants.whiteColor),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                  ],
                ),
              ),
              isTyped
                  ? ProductGridSection(
                      products: _products,
                    )
                  : const EmptySearchSuggestionSection(),
            ])));
  }
}
