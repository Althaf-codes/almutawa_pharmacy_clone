import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:pharmacy_app/payment/constants.dart';
import 'package:pharmacy_app/provider/bottomnav_provider.dart';
import 'package:pharmacy_app/provider/cart_provider.dart';
import 'package:pharmacy_app/provider/category_product_provider.dart';
import 'package:pharmacy_app/provider/favorite_provider.dart';
import 'package:pharmacy_app/provider/product_provider.dart';
import 'package:pharmacy_app/route/router.dart';
import 'package:pharmacy_app/utils/constants.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

void main() async {
  await _setup();

  if (kIsWeb) {
    runApp(DevicePreview(
        backgroundColor: Colors.white,
        enabled: true,
        defaultDevice: Devices.ios.iPhone13ProMax,
        isToolbarVisible: true,
        availableLocales: [Locale('en', 'US')],
        tools: const [
          DeviceSection(
            model: true, // Option to change device model to fit your needs
            orientation: false, // Lock to portrait for consistent demo
            frameVisibility: false, // Hide frame options
            virtualKeyboard: false, // Hide keyboard
          ),

          // Theme switching section
          // SystemSection(
          //   locale: false, // Hide language options - we're keeping it English only
          //   theme: false, // Show theme switcher if your app has dark/light modes
          // ),

          // Disable accessibility for demo simplicity
          // AccessibilitySection(
          //   boldText: false,
          //   invertColors: false,
          //   textScalingFactor: false,
          //   accessibleNavigation: false,
          // ),

          // Hide extra settings to keep demo focused
          // SettingsSection(
          //   backgroundTheme: false,
          //   toolsTheme: false,
          // ),
        ],

        // Curated list of devices for comprehensive preview
        devices: [
          // ... Devices.all, // uncomment to see all devices

          // Popular Android Devices
          Devices.android.samsungGalaxyA50, // Mid-range
          Devices.android.samsungGalaxyNote20, // Large screen
          Devices.android.samsungGalaxyS20, // Flagship
          Devices.android.samsungGalaxyNote20Ultra, // Premium
          Devices.android.onePlus8Pro, // Different aspect ratio
          Devices.android.sonyXperia1II, // Tall screen

          // Popular iOS Devices
          Devices.ios.iPhoneSE, // Small screen
          Devices.ios.iPhone12, // Standard size
          Devices.ios.iPhone12Mini, // Compact
          Devices.ios.iPhone12ProMax, // Large
          Devices.ios.iPhone13, // Latest standard
          Devices.ios.iPhone13ProMax, // Latest large
          Devices.ios.iPhone13Mini, // Latest compact
          // Devices.ios.iPhoneSE, // Budget option
        ],

        /// Your app's entry point
        builder: (context) => const MyApp()));
  } else {
    runApp(const MyApp());
  }
}

Future<void> _setup() async {
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = stripePublishableKey;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => BottomNavProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => CategoryProductProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoriteProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => CartProvider(),
        )
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.grey[200],
          useMaterial3: true,
          scrollbarTheme: const ScrollbarThemeData(
              thickness: WidgetStatePropertyAll(0),
              radius: Radius.circular(0),
              thumbColor: WidgetStatePropertyAll(AppConstants.greenColor),
              interactive: false),
        ),

        // home:
        // const App()
        // const AccountScreen()
        //  const CartScreen()
        // const SearchScreen()
        // const EmptyCartScreen()
        // const NewArrivalScreen(),
        // const FilterScreen(),

        //     const CategorywiseProductsScreen(
        //   title: 'Specialty Medicines',
        // ),
        // const MainScreen(),
        // const ProductDetailScreen(),
      ),
    );
  }
}
