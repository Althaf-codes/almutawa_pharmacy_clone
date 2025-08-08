import 'dart:convert';

class Product {
  final String id;
  final String image;
  final String title;
  final String description;
  final double price;
  final int discount;
  final bool hasDiscount;
  final String brandName;
  final String sku;
  final bool hasStock;
  final int totalStock;
  final bool isNew;
  final String mainCategory;
  final String category;
  final String subCategory;

  Product({
    required this.id,
    required this.image,
    required this.title,
    required this.description,
    required this.price,
    required this.discount,
    required this.hasDiscount,
    required this.brandName,
    required this.sku,
    required this.hasStock,
    required this.totalStock,
    required this.isNew,
    required this.mainCategory,
    required this.category,
    required this.subCategory,
  });

  Product copyWith({
    String? id,
    String? image,
    String? title,
    String? description,
    double? price,
    int? discount,
    bool? hasDiscount,
    String? brandName,
    String? sku,
    bool? hasStock,
    int? totalStock,
    bool? isNew,
    String? mainCategory,
    String? category,
    String? subCategory,
  }) =>
      Product(
        id: id ?? this.id,
        image: image ?? this.image,
        title: title ?? this.title,
        description: description ?? this.description,
        price: price ?? this.price,
        discount: discount ?? this.discount,
        hasDiscount: hasDiscount ?? this.hasDiscount,
        brandName: brandName ?? this.brandName,
        sku: sku ?? this.sku,
        hasStock: hasStock ?? this.hasStock,
        totalStock: totalStock ?? this.totalStock,
        isNew: isNew ?? this.isNew,
        mainCategory: mainCategory ?? this.mainCategory,
        category: category ?? this.category,
        subCategory: subCategory ?? this.subCategory,
      );
  static final emptyProduct = Product(
      id: "",
      image: "",
      title: "",
      description: "",
      price: 0,
      discount: 0,
      hasDiscount: false,
      brandName: "",
      sku: "",
      hasStock: false,
      totalStock: 0,
      isNew: false,
      mainCategory: "",
      category: "",
      subCategory: "");

  factory Product.fromJson(String str) => Product.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Product.fromMap(Map<String, dynamic> json) => Product(
        id: json["id"],
        image: json["image"],
        title: json["title"],
        description: json["description"],
        price: json["price"],
        discount: json["discount"],
        hasDiscount: json["hasDiscount"],
        brandName: json["brandName"],
        sku: json["sku"],
        hasStock: json["hasStock"],
        totalStock: json["totalStock"],
        isNew: json["isNew"],
        mainCategory: json["mainCategory"],
        category: json["category"],
        subCategory: json["subCategory"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "image": image,
        "title": title,
        "description": description,
        "price": price,
        "discount": discount,
        "hasDiscount": hasDiscount,
        "brandName": brandName,
        "sku": sku,
        "hasStock": hasStock,
        "totalStock": totalStock,
        "isNew": isNew,
        "mainCategory": mainCategory,
        "category": category,
        "subCategory": subCategory,
      };
}
