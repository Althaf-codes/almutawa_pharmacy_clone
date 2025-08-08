// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:pharmacy_app/common/screens/product_detail_screen.dart';

import 'package:pharmacy_app/common/widgets/similar_product_card.dart';
import 'package:pharmacy_app/model/product_model.dart';
import 'package:pharmacy_app/utils/constants.dart';

class RelatedProductSection extends StatelessWidget {
  final String title;
  final List<Product> similarProducts;

  const RelatedProductSection({
    super.key,
    required this.title,
    required this.similarProducts,
  });

//   @override
//   State<RelatedProductSection> createState() => _RelatedProductSectionState();
// }

// class _RelatedProductSectionState extends State<RelatedProductSection> {
  // late ScrollController _scrollController;

  // @override
  // void initState() {
  //   _scrollController = ScrollController();
  //   super.initState();
  // }

  // @override
  // void dispose() {
  //   _scrollController.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12.0, bottom: 12),
          child: Text(
            title,
            style: AppConstants.headingBlack.copyWith(letterSpacing: 1),
          ),
        ),
        SizedBox(
          height: 300,
          // color: Colors.blue,
          child: ListView.builder(
              controller: ScrollController(),
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: similarProducts.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    List<Product> relatedProducts = similarProducts
                        .where((product) => product != similarProducts[index])
                        .toList();
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ProductDetailScreen(
                                productId: 1,
                                product: similarProducts[index],
                                similarProducts: relatedProducts)));
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: similarProductCard(product: similarProducts[index]),
                  ),
                );
              }),
        )
      ],
    );
  }
}
