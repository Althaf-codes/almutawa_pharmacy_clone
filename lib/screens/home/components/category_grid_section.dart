import 'package:flutter/material.dart';
import 'package:pharmacy_app/common/screens/categorywise_products_screen.dart';

class CategoryGridSection extends StatefulWidget {
  const CategoryGridSection({super.key});

  @override
  State<CategoryGridSection> createState() => _ProductGridSectionState();
}

class _ProductGridSectionState extends State<CategoryGridSection> {
  late ScrollController _scrollController;
  List<String> imgUrls = [
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJIDMd25jqhnMRYPB9YzR6EIuyoPOaO7dz1Hvl4Rs5zSWZKO-AxQSR0TB4jkDlc5vwOUY&usqp=CAU",
    "https://img.pikbest.com/origin/09/02/31/76zpIkbEsTFJA.jpg!w700wp",
    "https://img.pikbest.com/origin/06/29/93/87upIkbEsTe7p.jpg!f305cw",
    "https://img.pikbest.com/origin/10/42/99/47spIkbEsTTWM.jpg!f305cw",
  ];
  List<String> title = [
    "Skin Care",
    "Luxury Cosmetics",
    "Premium Cosmetics",
    "Night Beauty"
  ];
  // "https://thumbs.dreamstime.com/b/cosmetics-beauty-products-make-up-sale-banner-glowing-neon-background-pink-sparkles-discount-off-promo-advertising-146396111.jpg",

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
          itemCount: 4,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CategorywiseProductsScreen(
                              title: title[index],
                              hasTab: false,
                            )));
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: Container(
                    height: 200,
                    width: 200,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                            image: NetworkImage(
                              imgUrls[index],
                              // "https://thumbs.dreamstime.com/b/light-blue-background-moisturizing-cosmetic-premium-product-vector-d-illustration-poster-beautiful-spray-bottle-88822325.jpg"
                              // "https://www.shutterstock.com/image-vector/concept-skin-care-cosmetic-regenerate-260nw-2163799449.jpg"
                            ),
                            fit: BoxFit.cover))),
              ),
            );
          }),
    );
  }
}
