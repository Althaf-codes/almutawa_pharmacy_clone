import 'package:flutter/material.dart';
import 'package:pharmacy_app/screens/search/components/search_suggestion_widget.dart';
import 'package:pharmacy_app/utils/constants.dart';

class EmptySearchSuggestionSection extends StatefulWidget {
  const EmptySearchSuggestionSection({super.key});

  @override
  State<EmptySearchSuggestionSection> createState() =>
      _EmptySearchSuggestionSectionState();
}

class _EmptySearchSuggestionSectionState
    extends State<EmptySearchSuggestionSection> {
  late ScrollController _scrollController;
  bool isTyped = false;
  List<String> searchSuggestion = [
    "Panadol",
    "Moisturizer",
    "Cream",
    "Vitamin",
    "Flue"
  ];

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
    return Column(
      children: [
        const SizedBox(
          height: 30,
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Text(
              "Popular Searches",
              style: AppConstants.headingBlack
                  .copyWith(color: AppConstants.greenColor, letterSpacing: 1),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Wrap(
          children: [
            ...List.generate(searchSuggestion.length, (index) {
              return searchSuggestionWidget(
                  title: searchSuggestion[index], ontap: () {});
            }),
          ],
        ),
        const SizedBox(
          height: 30,
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Text(
              "Browse our brands",
              style: AppConstants.headingBlack
                  .copyWith(color: AppConstants.greenColor, letterSpacing: 1),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        SizedBox(
          height: 100,
          // color: Colors.blue,s
          child: ListView.builder(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: 5,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(
                      left: 8.0, top: 8, bottom: 8, right: 12),
                  child: Container(
                    height: 100,
                    width: 150,
                    color: Colors.white,
                    padding: const EdgeInsets.all(5),
                    child: Image.network(
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAFN4nwAlkgZJ5rxtpzN4WFsQL_O98CJRdT2OOgL7kRueDjsd29Hgn8w1dlyucdTlLLIs&usqp=CAU",
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
                    ),
                  ),
                );
              }),
        )
      ],
    );
  }
}
