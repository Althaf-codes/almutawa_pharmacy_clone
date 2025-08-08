import 'package:flutter/material.dart';
import 'package:pharmacy_app/common/widgets/product_grid_section.dart';
import 'package:pharmacy_app/model/product_model.dart';
import 'package:pharmacy_app/provider/product_provider.dart';
import 'package:provider/provider.dart';

class SubcategoryProductScreen extends StatefulWidget {
  final String categoryId;
  final String subCategoryId;
  const SubcategoryProductScreen(
      {super.key, required this.categoryId, required this.subCategoryId});

  @override
  State<SubcategoryProductScreen> createState() =>
      _SubcategoryProductScreenState();
}

class _SubcategoryProductScreenState extends State<SubcategoryProductScreen> {
  late List<Product> products;

  @override
  void initState() {
    fetchFakeProducts();
    super.initState();
  }

  void fetchProducts() {
    // need to make a http call with these ID's to get products
  }
  void fetchFakeProducts() {
    products = Provider.of<ProductProvider>(context, listen: false)
        .onlineExclusiveOffers;
  }

  @override
  Widget build(BuildContext context) {
    return ProductGridSection(
      products: products,
    );
  }
}
