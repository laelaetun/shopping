import 'package:go_router/go_router.dart';
import 'package:shopping/categories/presentation/view/category_page.dart';
import 'package:shopping/categories/presentation/view/insert_category_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      /// Category List Page
      GoRoute(
        path: '/',
        name: 'category',
        builder: (context, state) => const InsertCategoryPage(),
      ),

      /// Category Detail Page
      GoRoute(
        path: '/categoryDetail',
        name: 'categoryDetail',
        builder: (context, state) => const CategoryPage(),
      ),
    ],
  );
}
