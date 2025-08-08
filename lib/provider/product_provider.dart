import 'package:flutter/material.dart';
import 'package:pharmacy_app/common/data/app_data.dart';
import 'package:pharmacy_app/model/product_model.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> onlineExclusiveOffers = AppData.onlineExclusiveOffers;
  List<Product> newArrivals = AppData.newArrivals;
  List<Product> specificBrand = AppData.specificBrand;
}
