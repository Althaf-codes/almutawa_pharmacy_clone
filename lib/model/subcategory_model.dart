import 'dart:convert';

import 'package:pharmacy_app/model/product_model.dart';

class Subcategory {
  final String id;

  final String name;
  final List<Product> products;

  Subcategory({
    required this.id,
    required this.name,
    required this.products,
  });

  Subcategory copyWith({
    String? id,
    String? name,
    List<Product>? products,
  }) =>
      Subcategory(
        id: id ?? this.id,
        name: name ?? this.name,
        products: products ?? this.products,
      );

  factory Subcategory.fromJson(String str) =>
      Subcategory.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Subcategory.fromMap(Map<String, dynamic> json) => Subcategory(
        id: json["id"],
        name: json["name"],
        products:
            List<Product>.from(json["products"].map((x) => Product.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "products": List<dynamic>.from(products.map((x) => x.toMap())),
      };
}
