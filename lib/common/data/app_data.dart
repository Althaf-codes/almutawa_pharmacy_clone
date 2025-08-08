import 'package:pharmacy_app/model/product_model.dart';

class AppData {
  static final List<Product> onlineExclusiveOffers = [
    Product(
      id: "1",
      image: 'https://example.com/image31.jpg',
      title: 'Exclusive Skincare Set for Glowing Skin',
      description: '''
**About the product**  
A limited edition skincare set featuring essential products for radiant skin.

**Description**  
Includes a cleanser, toner, and moisturizer with nourishing ingredients.

**How to Use**  
Apply the cleanser to damp skin, rinse, and follow up with toner and moisturizer.

**Benefits**  
- Hydrates skin deeply  
- Reduces redness  
- Brightens complexion  
    ''',
      price: 8.000,
      discount: 20,
      hasDiscount: true,
      brandName: 'Glow Essentials',
      sku: 'GE-ESS-031',
      hasStock: true,
      totalStock: 50,
      isNew: true,
      mainCategory: 'Skin Care',
      category: 'Skincare Sets',
      subCategory: 'Exclusive',
    ),
    Product(
      id: "2",
      image: 'https://example.com/image32.jpg',
      title: 'Herbal Hair Oil for Thick Hair',
      description: '''
**About the product**  
Herbal hair oil blend designed for strong and shiny hair.

**How to Use**  
Massage into scalp and leave for 30 minutes before washing.

**Benefits**  
- Strengthens hair  
- Promotes growth  
- Nourishes scalp  
    ''',
      price: 12.500,
      discount: 10,
      hasDiscount: true,
      brandName: 'NatureCare',
      sku: 'NC-HO-032',
      hasStock: true,
      totalStock: 100,
      isNew: false,
      mainCategory: 'Hair Care',
      category: 'Oils & Treatments',
      subCategory: 'Exclusive',
    ),
    Product(
      id: "3",
      image: 'https://example.com/image33.jpg',
      title: 'Vitamin D3 Capsules',
      description: '''
**About the product**  
Daily vitamin D3 supplement to support bone health.

**Description**  
Contains 60 capsules with 1000 IU of Vitamin D3.

**How to Use**  
Take one capsule daily with water.

**Benefits**  
- Supports immune health  
- Aids calcium absorption  
    ''',
      price: 5.750,
      discount: 15,
      hasDiscount: true,
      brandName: 'Vitality Boost',
      sku: 'VB-D3-033',
      hasStock: true,
      totalStock: 200,
      isNew: false,
      mainCategory: 'Vitamins & Supplements',
      category: 'Vitamins',
      subCategory: 'Exclusive',
    ),
    Product(
      id: "4",
      image: 'https://example.com/image34.jpg',
      title: 'Organic Green Tea Pack',
      description: '''
**About the product**  
Premium organic green tea leaves packed for freshness.

**How to Use**  
Steep in hot water for 3-5 minutes.

**Description**  
Rich in antioxidants and known for boosting metabolism.

**Benefits**  
- Supports weight management  
- Reduces stress  
    ''',
      price: 9.990,
      discount: 5,
      hasDiscount: true,
      brandName: 'PureLeaf',
      sku: 'PL-GT-034',
      hasStock: true,
      totalStock: 150,
      isNew: true,
      mainCategory: 'Beverages',
      category: 'Tea',
      subCategory: 'Exclusive',
    ),
    Product(
      id: "5",
      image: 'https://example.com/image35.jpg',
      title: 'Luxury Candle Set',
      description: '''
**About the product**  
Set of three luxury candles with calming scents.

**Description**  
Perfect for creating a relaxing ambiance at home.

**How to Use**  
Light the wick and place on a heat-safe surface.

**Benefits**  
- Long-lasting fragrance  
- Soothes the mind  
    ''',
      price: 14.300,
      discount: 20,
      hasDiscount: true,
      brandName: 'CalmLiving',
      sku: 'CL-CS-035',
      hasStock: true,
      totalStock: 40,
      isNew: true,
      mainCategory: 'Home',
      category: 'Candles & Scents',
      subCategory: 'Exclusive',
    ),
    Product(
      id: "6",
      image: 'https://example.com/image36.jpg',
      title: 'Essential Oil Diffuser',
      description: '''
**About the product**  
Ultrasonic essential oil diffuser for aromatherapy.

**How to Use**  
Add water and a few drops of essential oil. Turn on to release fragrance.

**Benefits**  
- Enhances mood  
- Relieves stress  
- Purifies air  
    ''',
      price: 3.450,
      discount: 15,
      hasDiscount: true,
      brandName: 'AromaWave',
      sku: 'AW-ED-036',
      hasStock: true,
      totalStock: 75,
      isNew: false,
      mainCategory: 'Home',
      category: 'Aromatherapy',
      subCategory: 'Exclusive',
    ),
    Product(
      id: "7",
      image: 'https://example.com/image37.jpg',
      title: 'Organic Matcha Powder',
      description: '''
**About the product**  
High-quality, organic matcha powder for energy and focus.

**Description**  
Sourced from Japan, rich in antioxidants.

**Benefits**  
- Boosts metabolism  
- Provides lasting energy  
    ''',
      price: 7.600,
      discount: 25,
      hasDiscount: true,
      brandName: 'ZenBrew',
      sku: 'ZB-MP-037',
      hasStock: true,
      totalStock: 120,
      isNew: false,
      mainCategory: 'Beverages',
      category: 'Tea',
      subCategory: 'Exclusive',
    ),
    Product(
      id: "8",
      image: 'https://example.com/image38.jpg',
      title: 'Sleep Support Supplement',
      description: '''
**About the product**  
A natural supplement to promote restful sleep.

**How to Use**  
Take two capsules 30 minutes before bed.

**Benefits**  
- Reduces anxiety  
- Enhances sleep quality  
    ''',
      price: 4.200,
      discount: 10,
      hasDiscount: true,
      brandName: 'SleepWell',
      sku: 'SW-SS-038',
      hasStock: true,
      totalStock: 180,
      isNew: true,
      mainCategory: 'Vitamins & Supplements',
      category: 'Supplements',
      subCategory: 'Exclusive',
    ),
    Product(
      id: "9",
      image: 'https://example.com/image39.jpg',
      title: 'Hydrating Facial Mist',
      description: '''
**About the product**  
Refreshing facial mist for on-the-go hydration.

**Description**  
Infused with aloe and rose water.

**How to Use**  
Spray onto face and neck for instant refreshment.

**Benefits**  
- Soothes skin  
- Adds glow  
    ''',
      price: 15.000,
      discount: 20,
      hasDiscount: true,
      brandName: 'FreshGlow',
      sku: 'FG-FM-039',
      hasStock: true,
      totalStock: 90,
      isNew: false,
      mainCategory: 'Skin Care',
      category: 'Face Mist',
      subCategory: 'Exclusive',
    ),
    Product(
      id: "10",
      image: 'https://example.com/image40.jpg',
      title: 'Charcoal Face Mask',
      description: '''
**About the product**  
Detoxifying charcoal face mask for clear skin.

**How to Use**  
Apply a thin layer to face, leave for 10-15 minutes, then rinse.

**Benefits**  
- Removes impurities  
- Unclogs pores  
- Improves skin texture  
    ''',
      price: 11.800,
      discount: 30,
      hasDiscount: true,
      brandName: 'SkinPure',
      sku: 'SP-CM-040',
      hasStock: true,
      totalStock: 60,
      isNew: false,
      mainCategory: 'Skin Care',
      category: 'Masks',
      subCategory: 'Exclusive',
    ),
  ];

  static final List<Product> newArrivals = [
    Product(
      id: "11",
      image: 'https://example.com/image41.jpg',
      title: 'Revitalizing Face Serum',
      description: '''
**About the product**  
A lightweight serum enriched with vitamins and antioxidants.

**Description**  
This serum is designed to nourish and rejuvenate the skin, reducing the appearance of fine lines.

**How to Use**  
Apply 2-3 drops onto clean skin, then massage gently.

**Benefits**  
- Hydrates skin deeply  
- Boosts radiance  
- Reduces signs of aging  
    ''',
      price: 4.800,
      discount: 0,
      hasDiscount: false,
      brandName: 'SkinLab',
      sku: 'SL-RS-041',
      hasStock: true,
      totalStock: 120,
      isNew: true,
      mainCategory: 'Skin Care',
      category: 'Serums',
      subCategory: 'New Arrival',
    ),
    Product(
      id: "12",
      image: 'https://example.com/image42.jpg',
      title: 'Natural Body Scrub',
      description: '''
**About the product**  
Exfoliating body scrub with natural sugar crystals and essential oils.

**Description**  
Designed to buff away dead skin cells and leave skin feeling smooth and refreshed.

**How to Use**  
Apply to damp skin, massage in circular motions, and rinse.

**Benefits**  
- Exfoliates and softens skin  
- Rejuvenates texture  
    ''',
      price: 6.250,
      discount: 5,
      hasDiscount: true,
      brandName: 'Organic Glow',
      sku: 'OG-BS-042',
      hasStock: true,
      totalStock: 200,
      isNew: true,
      mainCategory: 'Body Care',
      category: 'Scrubs',
      subCategory: 'New Arrival',
    ),
    Product(
      id: "13",
      image: 'https://example.com/image43.jpg',
      title: 'Hydrating Lip Balm Set',
      description: '''
**About the product**  
Set of three hydrating lip balms with a blend of natural oils.

**Description**  
Perfect for keeping lips moisturized and soft, available in various flavors.

**Benefits**  
- Moisturizes dry lips  
- Adds a natural shine  
- Long-lasting hydration  
    ''',
      price: 4.450,
      discount: 0,
      hasDiscount: false,
      brandName: 'PureLip',
      sku: 'PL-LBS-043',
      hasStock: true,
      totalStock: 80,
      isNew: true,
      mainCategory: 'Lip Care',
      category: 'Balms',
      subCategory: 'New Arrival',
    ),
    Product(
      id: "14",
      image: 'https://example.com/image44.jpg',
      title: 'Daily Multivitamin Gummies',
      description: '''
**About the product**  
A complete multivitamin gummy supplement to boost daily health.

**Description**  
These delicious gummies are packed with essential vitamins and minerals.

**How to Use**  
Take two gummies daily.

**Benefits**  
- Supports immune system  
- Boosts energy levels  
- Great taste  
    ''',
      price: 7.450,
      discount: 10,
      hasDiscount: true,
      brandName: 'NutriBites',
      sku: 'NB-MV-044',
      hasStock: true,
      totalStock: 150,
      isNew: true,
      mainCategory: 'Vitamins & Supplements',
      category: 'Vitamins',
      subCategory: 'New Arrival',
    ),
    Product(
      id: "15",
      image: 'https://example.com/image45.jpg',
      title: 'Silk Pillowcase Set',
      description: '''
**About the product**  
Luxurious silk pillowcase set for a smoother, healthier sleep experience.

**Description**  
The pillowcases reduce hair frizz and prevent skin wrinkles.

**How to Use**  
Place on pillow for a soft and cool sleep surface.

**Benefits**  
- Reduces bedhead  
- Prevents skin creases  
    ''',
      price: 10.000,
      discount: 0,
      hasDiscount: false,
      brandName: 'SleepLux',
      sku: 'SL-PCS-045',
      hasStock: true,
      totalStock: 50,
      isNew: true,
      mainCategory: 'Home',
      category: 'Bedding',
      subCategory: 'New Arrival',
    ),
    Product(
      id: "16",
      image: 'https://example.com/image46.jpg',
      title: 'Anti-Aging Eye Cream',
      description: '''
**About the product**  
A rich eye cream that reduces the appearance of dark circles and fine lines.

**How to Use**  
Apply a small amount under and around the eyes, gently patting until absorbed.

**Benefits**  
- Diminishes wrinkles  
- Reduces puffiness  
- Hydrates delicate skin  
    ''',
      price: 5.000,
      discount: 5,
      hasDiscount: true,
      brandName: 'YouthRenew',
      sku: 'YR-EC-046',
      hasStock: true,
      totalStock: 70,
      isNew: true,
      mainCategory: 'Skin Care',
      category: 'Eye Care',
      subCategory: 'New Arrival',
    ),
    Product(
      id: "17",
      image: 'https://example.com/image47.jpg',
      title: 'Essential Oil Roller Set',
      description: '''
**About the product**  
Set of three essential oil rollers with calming, energizing, and uplifting blends.

**How to Use**  
Apply to pulse points as needed for aromatherapy.

**Benefits**  
- Boosts mood  
- Relieves stress  
- Convenient travel size  
    ''',
      price: 8.9000,
      discount: 10,
      hasDiscount: true,
      brandName: 'AromaJoy',
      sku: 'AJ-EO-047',
      hasStock: true,
      totalStock: 130,
      isNew: true,
      mainCategory: 'Aromatherapy',
      category: 'Oils & Diffusers',
      subCategory: 'New Arrival',
    ),
    Product(
      id: "18",
      image: 'https://example.com/image48.jpg',
      title: 'Detoxifying Clay Mask',
      description: '''
**About the product**  
A clay mask that draws out impurities and refreshes the skin.

**How to Use**  
Apply evenly on the face, leave for 10 minutes, then rinse with warm water.

**Benefits**  
- Removes impurities  
- Unclogs pores  
- Reduces excess oil  
    ''',
      price: 8.500,
      discount: 0,
      hasDiscount: false,
      brandName: 'SkinEssence',
      sku: 'SE-CM-048',
      hasStock: true,
      totalStock: 65,
      isNew: true,
      mainCategory: 'Skin Care',
      category: 'Masks',
      subCategory: 'New Arrival',
    ),
    Product(
      id: "19",
      image: 'https://example.com/image49.jpg',
      title: 'Satin Hair Scrunchies Pack',
      description: '''
**About the product**  
Pack of six satin hair scrunchies in assorted colors for all-day comfort.

**Description**  
Perfect for preventing hair breakage and adding a stylish touch.

**Benefits**  
- Reduces hair damage  
- Holds hair gently  
    ''',
      price: 4.300,
      discount: 5,
      hasDiscount: true,
      brandName: 'SmoothLocks',
      sku: 'SL-HS-049',
      hasStock: true,
      totalStock: 100,
      isNew: true,
      mainCategory: 'Hair Care',
      category: 'Accessories',
      subCategory: 'New Arrival',
    ),
    Product(
      id: "20",
      image: 'https://example.com/image50.jpg',
      title: 'Portable Massage Gun',
      description: '''
**About the product**  
A compact massage gun for relieving muscle tension and soreness.

**Description**  
Features multiple speed settings for personalized massage therapy.

**How to Use**  
Turn on and use on sore areas, adjusting speed as needed.

**Benefits**  
- Eases muscle soreness  
- Improves blood flow  
- Compact and easy to carry  
    ''',
      price: 3.500,
      discount: 20,
      hasDiscount: true,
      brandName: 'FitRelief',
      sku: 'FR-MG-050',
      hasStock: true,
      totalStock: 45,
      isNew: true,
      mainCategory: 'Health & Wellness',
      category: 'Massage Tools',
      subCategory: 'New Arrival',
    ),
  ];

  static final List<Product> specificBrand = [
    Product(
      id: "21",
      image: 'https://example.com/image51.jpg',
      title: 'Milky Jelly Cleanser',
      description: '''
**About the product**  
A gentle, pH-balanced daily cleanser for all skin types.

**Description**  
Milky Jelly Cleanser is designed to remove dirt and makeup without stripping the skin.

**How to Use**  
Massage onto wet skin, then rinse thoroughly.

**Benefits**  
- Safe for sensitive skin  
- Hydrates while cleansing  
- Non-comedogenic  
    ''',
      price: 7.300,
      discount: 0,
      hasDiscount: false,
      brandName: 'Glossier',
      sku: 'GJ-MJC-051',
      hasStock: true,
      totalStock: 200,
      isNew: false,
      mainCategory: 'Skin Care',
      category: 'Cleansers',
      subCategory: 'Face Wash',
    ),
    Product(
      id: "22",
      image: 'https://example.com/image52.jpg',
      title: 'Balm Dotcom',
      description: '''
**About the product**  
A versatile, hydrating lip balm available in multiple flavors.

**Description**  
Nourishing lip balm that provides long-lasting hydration and shine.

**How to Use**  
Apply as needed on lips and dry areas.

**Benefits**  
- Multi-purpose use  
- Soothes dry skin  
- Various flavors available  
    ''',
      price: 5.750,
      discount: 0,
      hasDiscount: false,
      brandName: 'Glossier',
      sku: 'GJ-BDC-052',
      hasStock: true,
      totalStock: 150,
      isNew: true,
      mainCategory: 'Lip Care',
      category: 'Balms',
      subCategory: 'Lip Balm',
    ),
    Product(
      id: "23",
      image: 'https://example.com/image53.jpg',
      title: 'Futuredew Oil Serum Hybrid',
      description: '''
**About the product**  
An oil-serum hybrid that provides an immediate dewy glow.

**Description**  
Perfect for a long-lasting, radiant finish that lasts up to 12 hours.

**How to Use**  
Apply two pumps on the face as the last step in your skincare routine.

**Benefits**  
- Instant glow  
- Non-greasy finish  
- Long-lasting hydration  
    ''',
      price: 6.500,
      discount: 10,
      hasDiscount: true,
      brandName: 'Glossier',
      sku: 'GJ-FDO-053',
      hasStock: true,
      totalStock: 80,
      isNew: false,
      mainCategory: 'Skin Care',
      category: 'Serums',
      subCategory: 'Face Oil',
    ),
    Product(
      id: "24",
      image: 'https://example.com/image54.jpg',
      title: 'Boy Brow',
      description: '''
**About the product**  
An eyebrow grooming pomade designed to add fluff, shape, and hold.

**Description**  
Boy Brow thickens and shapes brows with a flexible hold formula.

**How to Use**  
Brush into brows for a natural, fluffy look.

**Benefits**  
- Natural tint  
- Flexible hold  
- Long-lasting finish  
    ''',
      price: 4.000,
      discount: 5,
      hasDiscount: true,
      brandName: 'Glossier',
      sku: 'GJ-BB-054',
      hasStock: true,
      totalStock: 130,
      isNew: false,
      mainCategory: 'Makeup',
      category: 'Brows',
      subCategory: 'Pomade',
    ),
    Product(
      id: "25",
      image: 'https://example.com/image55.jpg',
      title: 'Cloud Paint',
      description: '''
**About the product**  
A seamless, buildable gel-cream blush for a natural-looking glow.

**How to Use**  
Dab onto cheeks and blend for a soft, natural flush.

**Benefits**  
- Buildable color  
- Lightweight formula  
- Natural finish  
    ''',
      price: 5.000,
      discount: 0,
      hasDiscount: false,
      brandName: 'Glossier',
      sku: 'GJ-CP-055',
      hasStock: true,
      totalStock: 100,
      isNew: true,
      mainCategory: 'Makeup',
      category: 'Blush',
      subCategory: 'Gel-Cream Blush',
    ),
    Product(
      id: "26",
      image: 'https://example.com/image56.jpg',
      title: 'Perfecting Skin Tint',
      description: '''
**About the product**  
A lightweight skin tint for a natural, even complexion.

**Description**  
This breathable tint evens skin tone without covering freckles.

**How to Use**  
Apply a few drops and blend with fingers.

**Benefits**  
- Sheer coverage  
- Breathable formula  
- Enhances natural skin texture  
    ''',
      price: 2.300,
      discount: 0,
      hasDiscount: false,
      brandName: 'Glossier',
      sku: 'GJ-PST-056',
      hasStock: true,
      totalStock: 90,
      isNew: false,
      mainCategory: 'Makeup',
      category: 'Face',
      subCategory: 'Foundation',
    ),
    Product(
      id: "27",
      image: 'https://example.com/image57.jpg',
      title: 'Priming Moisturizer',
      description: '''
**About the product**  
A buildable moisturizer that creates the perfect base for makeup.

**Description**  
This cream adjusts to your skin’s needs and provides lasting hydration.

**How to Use**  
Apply a thin layer before makeup or as a stand-alone moisturizer.

**Benefits**  
- Soothes and hydrates  
- Preps skin for makeup  
- Lightweight feel  
    ''',
      price: 6.800,
      discount: 5,
      hasDiscount: true,
      brandName: 'Glossier',
      sku: 'GJ-PM-057',
      hasStock: true,
      totalStock: 85,
      isNew: true,
      mainCategory: 'Skin Care',
      category: 'Moisturizers',
      subCategory: 'Face Cream',
    ),
    Product(
      id: "28",
      image: 'https://example.com/image58.jpg',
      title: 'Generation G Lipstick',
      description: '''
**About the product**  
A matte, sheer lipstick for a just-blotted effect.

**How to Use**  
Swipe onto lips for buildable color and a soft matte finish.

**Benefits**  
- Buildable sheer color  
- Comfortable matte finish  
- Comes in multiple shades  
    ''',
      price: 3.900,
      discount: 0,
      hasDiscount: false,
      brandName: 'Glossier',
      sku: 'GJ-GG-058',
      hasStock: true,
      totalStock: 140,
      isNew: false,
      mainCategory: 'Makeup',
      category: 'Lips',
      subCategory: 'Lipstick',
    ),
    Product(
      id: "29",
      image: 'https://example.com/image59.jpg',
      title: 'Stretch Concealer',
      description: '''
**About the product**  
A buildable concealer with elastic micro-waxes for natural coverage.

**Description**  
Flexes with the skin, providing coverage without caking.

**How to Use**  
Tap onto desired areas with fingers or brush.

**Benefits**  
- Light to medium coverage  
- Dewy finish  
- Available in multiple shades  
    ''',
      price: 4.500,
      discount: 0,
      hasDiscount: false,
      brandName: 'Glossier',
      sku: 'GJ-SC-059',
      hasStock: true,
      totalStock: 100,
      isNew: true,
      mainCategory: 'Makeup',
      category: 'Face',
      subCategory: 'Concealer',
    ),
    Product(
      id: "30",
      image: 'https://example.com/image60.jpg',
      title: 'You Eau de Parfum',
      description: '''
**About the product**  
A unique fragrance that adjusts to your natural skin chemistry.

**Description**  
A fresh, comforting scent with notes of pink pepper, woodsy iris, and ambrette.

**How to Use**  
Spritz onto pulse points for a long-lasting scent.

**Benefits**  
- Personal, unique scent  
- Long-lasting fragrance  
    ''',
      price: 3.400,
      discount: 15,
      hasDiscount: true,
      brandName: 'Glossier',
      sku: 'GJ-YEP-060',
      hasStock: true,
      totalStock: 75,
      isNew: false,
      mainCategory: 'Fragrance',
      category: 'Perfume',
      subCategory: 'Eau de Parfum',
    ),
  ];
}
