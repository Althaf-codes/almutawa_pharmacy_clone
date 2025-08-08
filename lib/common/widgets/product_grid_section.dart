// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:pharmacy_app/common/screens/product_detail_screen.dart';
import 'package:pharmacy_app/common/widgets/product_showcase_widget.dart';
import 'package:pharmacy_app/model/product_model.dart';

class ProductGridSection extends StatefulWidget {
  final List<Product> products;
  const ProductGridSection({
    super.key,
    required this.products,
  });

  @override
  State<ProductGridSection> createState() => _ProductGridSectionState();
}

class _ProductGridSectionState extends State<ProductGridSection> {
  late ScrollController _scrollController;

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
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
          controller: _scrollController,
          shrinkWrap: true,
          itemCount: widget.products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 3 / 5,
              crossAxisCount: 2,
              mainAxisSpacing: 2,
              crossAxisSpacing: 2),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                List<Product> similarProducts = widget.products
                    .where((product) => product != widget.products[index])
                    .toList();
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ProductDetailScreen(
                              productId: 1,
                              product: widget.products[index],
                              similarProducts: similarProducts,
                            )));
              },
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: ProductShowcaseWidget(
                    key: ValueKey(widget.products[index].id),
                    hasBadge: widget.products[index].isNew ||
                        widget.products[index].hasDiscount,
                    product: widget.products[index]),
              ),
            );
            // );
          }),
    );
  }
}
// GestureDetector(
                // onTap: () {
                // List<Product> similarProducts = widget.products
                //     .where((product) => product != widget.products[index])
                //     .toList();
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => ProductDetailScreen(
                //               productId: 1,
                //               product: widget.products[index],
                //               similarProducts: similarProducts,
                //             )));
                // },
                // child: