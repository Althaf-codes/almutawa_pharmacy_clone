import 'package:go_router/go_router.dart';
import 'package:pharmacy_app/common/screens/categorywise_products_screen.dart';
import 'package:pharmacy_app/common/screens/filter_screen.dart';
import 'package:pharmacy_app/common/screens/product_detail_screen.dart';
import 'package:pharmacy_app/model/product_model.dart';
import 'package:pharmacy_app/screens/account/account_screen.dart';
import 'package:pharmacy_app/screens/cart/cart_screen.dart';
import 'package:pharmacy_app/screens/home/home_screen.dart';
import 'package:pharmacy_app/screens/main_screen.dart';
import 'package:pharmacy_app/screens/newArrivals/all_category_screen.dart';
import 'package:pharmacy_app/screens/search/search_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/home',
    routes: [
      ShellRoute(
        // Persistent Bottom Navigation Shell
        builder: (context, state, child) {
          return MainScreen(child: child);
        },
        routes: [
          // Main navigation routes with bottom nav items
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
              path: '/allcategory',
              builder: (context, state) => const AllCategoryScreen(),
              routes: [
                GoRoute(
                    path:
                        '/category', //'/category/:id (for getting list of subCategories and their products based on url)
                    builder: (context, state) {
                      // final String categoryId =
                      //     state.pathParameters["id"] ?? "";
                      return CategorywiseProductsScreen(
                          title: state.uri.queryParameters["title"] ??
                              "New Arrivals");
                    })
              ]),
          GoRoute(
            path: '/cart',
            builder: (context, state) => const CartScreen(),
          ),
          GoRoute(
            path: '/search',
            builder: (context, state) => const SearchScreen(),
          ),
          GoRoute(
            path: '/account',
            builder: (context, state) => const AccountScreen(),
          ),
        ],
      ),

      // Global ProductDetailScreen route
      GoRoute(
        path: '/product/:id',
        builder: (context, state) {
          final productId = state.pathParameters['id'];
          return ProductDetailScreen(
            productId: int.parse(productId!),
            product: Product.emptyProduct,
            similarProducts: [],
          );
        },
      ),
      GoRoute(
        path: '/filter',
        builder: (context, state) {
          return const FilterScreen();
        },
      ),
    ],
  );
}
