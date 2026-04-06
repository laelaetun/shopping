import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping/application/di/injection.dart';
import 'package:shopping/application/router/approuter.dart';
import 'package:shopping/categories/presentation/bloc/category_bloc.dart';
import 'package:shopping/categories/presentation/bloc/category_event.dart';
import 'package:shopping/categories/presentation/category_detail/bloc/category_detail_bloc.dart';
import 'package:shopping/categories/presentation/category_detail/bloc/category_detail_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Injection.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CategoryBloc>(
          create: (context) => getIt<CategoryBloc>()..add(LoadCategoryEvent()),
        ),
        BlocProvider<CategoryDetailBloc>(
          create: (context) =>
              getIt<CategoryDetailBloc>()..add(LoadedCategoryEvent()),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Shopping App',
        routerConfig: AppRouter.router,
      ),
    );
  }
}
