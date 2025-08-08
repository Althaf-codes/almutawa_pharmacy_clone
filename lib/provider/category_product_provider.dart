import 'package:flutter/material.dart';
import 'package:pharmacy_app/common/screens/categorywise_products_screen.dart';
import 'package:pharmacy_app/model/product_model.dart';
import 'package:pharmacy_app/model/subcategory_model.dart';

class CategoryProductProvider extends ChangeNotifier {
  List<Subcategory> allSubCategory = [
    Subcategory(
      id: "111",
      name: "Antibiotics",
      products: [
        Product(
          id: "31",
          image: "antibiotic1.jpg",
          title: "Antibiotic A",
          description: "Effective against bacterial infections.",
          price: 5.0,
          discount: 10,
          hasDiscount: true,
          brandName: "MediPharm",
          sku: "ANTB-001",
          hasStock: true,
          totalStock: 50,
          isNew: true,
          mainCategory: "Medications",
          category: "Specialty Medicines",
          subCategory: "Antibiotics",
        ),
        Product(
          id: "32",
          image: "antibiotic2.jpg",
          title: "Antibiotic B",
          description: "Broad spectrum antibiotic.",
          price: 8.0,
          discount: 5,
          hasDiscount: true,
          brandName: "HealthPlus",
          sku: "ANTB-002",
          hasStock: true,
          totalStock: 100,
          isNew: false,
          mainCategory: "Medications",
          category: "Specialty Medicines",
          subCategory: "Antibiotics",
        ),
        Product(
          id: "33",
          image: "antibiotic3.jpg",
          title: "Antibiotic C",
          description: "Treatment for bacterial infections.",
          price: 7.5,
          discount: 0,
          hasDiscount: false,
          brandName: "MediPharm",
          sku: "ANTB-003",
          hasStock: false,
          totalStock: 0,
          isNew: true,
          mainCategory: "Medications",
          category: "Specialty Medicines",
          subCategory: "Antibiotics",
        ),
        Product(
          id: '34',
          image: 'url_to_image',
          title: 'Amoxicillin 500mg',
          description: 'Effective antibiotic for bacterial infections.',
          price: 3.5,
          discount: 10,
          hasDiscount: true,
          brandName: 'MedPlus',
          sku: 'ANTB001',
          hasStock: true,
          totalStock: 50,
          isNew: false,
          mainCategory: 'Medications',
          category: 'Specialty Medicines',
          subCategory: 'Antibiotics',
        ),
        Product(
          id: '35',
          image: 'url_to_image',
          title: 'Ciprofloxacin 250mg',
          description: 'Broad-spectrum antibiotic for various infections.',
          price: 4.8,
          discount: 15,
          hasDiscount: true,
          brandName: 'HealthCo',
          sku: 'ANTB002',
          hasStock: true,
          totalStock: 75,
          isNew: true,
          mainCategory: 'Medications',
          category: 'Specialty Medicines',
          subCategory: 'Antibiotics',
        ),
        Product(
          id: '36',
          image: 'url_to_image',
          title: 'Azithromycin 500mg',
          description: 'Common antibiotic for respiratory infections.',
          price: 6.3,
          discount: 5,
          hasDiscount: true,
          brandName: 'CareMeds',
          sku: 'ANTB003',
          hasStock: true,
          totalStock: 120,
          isNew: false,
          mainCategory: 'Medications',
          category: 'Specialty Medicines',
          subCategory: 'Antibiotics',
        ),
        Product(
          id: '37',
          image: 'url_to_image',
          title: 'Levofloxacin 750mg',
          description: 'Potent antibiotic for severe bacterial infections.',
          price: 9.2,
          discount: 0,
          hasDiscount: false,
          brandName: 'PharmaLife',
          sku: 'ANTB004',
          hasStock: true,
          totalStock: 30,
          isNew: false,
          mainCategory: 'Medications',
          category: 'Specialty Medicines',
          subCategory: 'Antibiotics',
        ),
        Product(
          id: '38',
          image: 'url_to_image',
          title: 'Doxycycline 100mg',
          description: 'Antibiotic for respiratory and skin infections.',
          price: 5.7,
          discount: 20,
          hasDiscount: true,
          brandName: 'Medex',
          sku: 'ANTB005',
          hasStock: true,
          totalStock: 60,
          isNew: false,
          mainCategory: 'Medications',
          category: 'Specialty Medicines',
          subCategory: 'Antibiotics',
        ),
      ],
    ),
    Subcategory(
      id: "112",
      name: "Anti Inflammatory",
      products: [
        Product(
          id: "40",
          image: "vitaminA.jpg",
          title: "Vitamin A",
          description: "Supports immune system and vision.",
          price: 2.5,
          discount: 15,
          hasDiscount: true,
          brandName: "VitalHealth",
          sku: "VITA-001",
          hasStock: true,
          totalStock: 150,
          isNew: true,
          mainCategory: "Vitamins & Supplements",
          category: "Vitamins",
          subCategory: "Vitamins",
        ),
        Product(
          id: "41",
          image: "vitaminB.jpg",
          title: "Vitamin B Complex",
          description: "Supports energy and metabolism.",
          price: 6.0,
          discount: 10,
          hasDiscount: true,
          brandName: "WellCare",
          sku: "VITB-001",
          hasStock: true,
          totalStock: 80,
          isNew: false,
          mainCategory: "Vitamins & Supplements",
          category: "Vitamins",
          subCategory: "Vitamins",
        ),
        Product(
          id: "42",
          image: "vitaminC.jpg",
          title: "Vitamin C",
          description: "Antioxidant and immune support.",
          price: 3.2,
          discount: 0,
          hasDiscount: false,
          brandName: "NutriLife",
          sku: "VITC-001",
          hasStock: true,
          totalStock: 200,
          isNew: false,
          mainCategory: "Vitamins & Supplements",
          category: "Vitamins",
          subCategory: "Vitamins",
        ),
        Product(
          id: "43",
          image: "vitaminD.jpg",
          title: "Vitamin D3",
          description: "Supports bone health.",
          price: 4.5,
          discount: 5,
          hasDiscount: true,
          brandName: "VitalHealth",
          sku: "VITD-001",
          hasStock: false,
          totalStock: 0,
          isNew: true,
          mainCategory: "Vitamins & Supplements",
          category: "Vitamins",
          subCategory: "Vitamins",
        ),
        Product(
          id: '44',
          image: 'url_to_image',
          title: 'Cenovis Vitamin C 500mg',
          description: 'Daily vitamin C supplement for immune support.',
          price: 3.0,
          discount: 10,
          hasDiscount: true,
          brandName: 'Cenovis',
          sku: 'VITC001',
          hasStock: true,
          totalStock: 80,
          isNew: false,
          mainCategory: 'Vitamins & Supplements',
          category: 'Vitamins',
          subCategory: 'Vitamin C',
        ),
        Product(
          id: '45',
          image: 'url_to_image',
          title: 'Nature’s Bounty Vitamin C',
          description: 'Antioxidant supplement for immune health.',
          price: 4.2,
          discount: 0,
          hasDiscount: false,
          brandName: "Natures's Bounty",
          sku: 'VITC002',
          hasStock: true,
          totalStock: 100,
          isNew: true,
          mainCategory: 'Vitamins & Supplements',
          category: 'Vitamins',
          subCategory: 'Vitamin C',
        ),
        Product(
          id: '46',
          image: 'url_to_image',
          title: 'Blackmores Vitamin C 1000mg',
          description: 'High-potency vitamin C supplement.',
          price: 5.5,
          discount: 5,
          hasDiscount: true,
          brandName: 'Blackmores',
          sku: 'VITC003',
          hasStock: true,
          totalStock: 60,
          isNew: false,
          mainCategory: 'Vitamins & Supplements',
          category: 'Vitamins',
          subCategory: 'Vitamin C',
        ),
      ],
    ),
    Subcategory(id: "113", name: "Eye + Ear Medicine", products: []),
    Subcategory(id: "114", name: "Gallstones", products: []),
    Subcategory(id: "115", name: "Liver Aid", products: []),
    Subcategory(id: "116", name: "Parasitic Worms Infection", products: []),
    Subcategory(id: "117", name: "Gastro Acidity + Heartburn", products: []),
    Subcategory(id: "118", name: "Gallstones", products: []),
    Subcategory(id: "119", name: "Liver Aid", products: []),
    Subcategory(id: "119", name: "Parasitic Worms Infection", products: []),
    Subcategory(id: "119", name: "Gastro Acidity + Heartburn", products: []),
    Subcategory(id: "119", name: "Women-Intimate Health", products: []),
    Subcategory(
        id: "119", name: "Reproductive Health + Fertility", products: []),
    Subcategory(id: "119", name: "Anti-Epileptic Drugs", products: []),
    Subcategory(id: "119", name: "Neuritis", products: []),
    Subcategory(id: "119", name: "Hormones", products: []),
    Subcategory(id: "119", name: "Urinary", products: []),
    Subcategory(id: "119", name: "Uric Acid + Gout", products: []),
    Subcategory(id: "119", name: "Pre Surgery Bowel Cleansing", products: []),
    Subcategory(id: "119", name: "Dopamine Receptor Agonists", products: []),
  ];

  List<Subcategory> filteredSubCategories = [];

  void init() {
    filteredSubCategories = allSubCategory;
    notifyListeners();
  }

  void filterSubCategory(
      {required List<String> brandNames, int minPrice = 1, int maxPrice = 15}) {
    filteredSubCategories = allSubCategory
        .map((subcategory) {
          List<Product> filteredProducts =
              subcategory.products.where((product) {
            final matchesBrand =
                brandNames.isEmpty || brandNames.contains(product.brandName);
            final matchesPrice =
                product.price >= minPrice && product.price <= maxPrice;
            return matchesBrand && matchesPrice;
          }).toList();

          return Subcategory(
            id: subcategory.id,
            name: subcategory.name,
            products: filteredProducts,
          );
        })
        .where((subcategory) => subcategory.products.isNotEmpty)
        .toList();

    notifyListeners();
  }

  // void sortSubCategory(String sortBy) {
  //   filteredSubCategories = allSubCategory.map((subcategory) {
  //     List<Product> sortedProducts = List<Product>.from(subcategory.products);

  //     switch (sortBy) {
  //       case 'new_arrivals':
  //         sortedProducts.sort((a, b) => b.isNew ? 1 : -1);
  //         break;
  //       case 'price_high_to_low':
  //         sortedProducts.sort((a, b) => b.price.compareTo(a.price));
  //         break;
  //       case 'price_low_to_high':
  //         sortedProducts.sort((a, b) => a.price.compareTo(b.price));
  //         break;
  //       // case 'featured':
  //       //   sortedProducts.sort((a, b) => b.isFeatured ? 1 : -1);
  //       //   break;
  //       // case 'on_sale':
  //       //   sortedProducts.sort((a, b) => b.isOnSale ? 1 : -1);
  //       //   break;
  //       // case 'top_seller':
  //       //   sortedProducts.sort((a, b) => b.isTopSeller ? 1 : -1);
  //       //   break;
  //     }

  //     return Subcategory(
  //       id: subcategory.id,
  //       name: subcategory.name,
  //       products: sortedProducts,
  //     );
  //   }).toList();

  //   notifyListeners();
  // }

  // void sortSubCategory(bool isHighToLowSelected, bool isLowToHighSelected,
  //     List<bool> sortChecks) {
  //   bool sortByNewArrival = sortChecks[0];
  //   // bool sortByFeatured = sortChecks[1];
  //   bool sortByOnSale = sortChecks[2];
  //   // bool sortByTopSeller = sortChecks[3];

  //   // sort by price if sortType is provided

  //   filteredSubCategories = filteredSubCategories.map((subcategory) {
  //     List<Product> sortedProducts = List<Product>.from(subcategory.products);

  //     sortedProducts.sort((a, b) {
  //       int priceComparison = isHighToLowSelected
  //           ? b.price.compareTo(a.price)
  //           : a.price.compareTo(b.price);

  //       if (priceComparison != 0) return priceComparison;

  //       //  calculate a score for each product based on sortOptions
  //       int calculateScore(Product product) {
  //         int score = 0;
  //         if (sortByNewArrival) {
  //           if (product.isNew) score += 3;
  //         }

  //         // our product model don't have these fields. Will add later..
  //         // if (sortByTopSeller) {
  //         //   if (product.topSeller) score += 2;
  //         // }

  //         if (sortByOnSale) {
  //           if (product.hasDiscount) score += 1;
  //         }
  //         // if (sortByFeatured) {
  //         //   if (product.isFeatured) score += 2;
  //         // }

  //         return score;
  //       }

  //       // compare products based on their calculated scores

  //       int scoreA = calculateScore(a);
  //       int scoreB = calculateScore(b);

  //       return scoreB.compareTo(scoreA); // Higher score first
  //     });

  //     return Subcategory(
  //         id: subcategory.id, name: subcategory.name, products: sortedProducts);
  //   }).toList();

  //   notifyListeners();
  // }

  void sortSubCategory(SortOption? selectedOption) {
    bool isHighToLowSelected = selectedOption == SortOption.highToLow;
    bool isLowToHighSelected = selectedOption == SortOption.lowToHigh;
    bool sortByNewArrival = selectedOption == SortOption.newArrival;
    bool sortByOnSale = selectedOption == SortOption.onSale;
    bool sortByFeatured = selectedOption == SortOption.featured;

    filteredSubCategories = filteredSubCategories.map((subcategory) {
      List<Product> products = List<Product>.from(subcategory.products);

      products.sort((a, b) {
        // Sort by price if High to Low or Low to High is selected
        if (isHighToLowSelected || isLowToHighSelected) {
          int priceComparison = isHighToLowSelected
              ? b.price.compareTo(a.price)
              : a.price.compareTo(b.price);
          if (priceComparison != 0) return priceComparison;
        }

        // Calculate a score for each product based on sort options
        int calculateScore(Product product) {
          int score = 0;
          if (sortByNewArrival && product.isNew) score += 3;
          if (sortByOnSale && product.hasDiscount) score += 2;
          if (sortByFeatured /* && product.isFeatured */) score += 1;

          return score;
        }

        // Compare products based on their calculated scores
        int scoreA = calculateScore(a);
        int scoreB = calculateScore(b);

        return scoreB.compareTo(scoreA); // Higher score first
      });

      return Subcategory(
          id: subcategory.id, name: subcategory.name, products: products);
    }).toList();

    notifyListeners();
  }
}
