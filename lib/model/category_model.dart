import 'dart:convert';

import 'package:pharmacy_app/model/subcategory_model.dart';

class Category {
  final String id;
  final String name;
  final List<Subcategory> subcategories;

  Category({
    required this.id,
    required this.name,
    required this.subcategories,
  });

  Category copyWith({
    String? id,
    String? name,
    List<Subcategory>? subcategories,
  }) =>
      Category(
        id: id ?? this.id,
        name: name ?? this.name,
        subcategories: subcategories ?? this.subcategories,
      );

  factory Category.fromJson(String str) => Category.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Category.fromMap(Map<String, dynamic> json) => Category(
        id: json["id"],
        name: json["name"],
        subcategories: List<Subcategory>.from(
            json["subcategories"].map((x) => Subcategory.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "subcategories":
            List<dynamic>.from(subcategories.map((x) => x.toMap())),
      };
}
