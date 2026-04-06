import 'package:get_it/get_it.dart';
import 'package:shopping/application/storage/local_storage.dart';
import 'package:shopping/categories/data/datasource/category_datasource.dart';
import 'package:shopping/categories/data/repository/category_repository_iml.dart';
import 'package:shopping/categories/domain/repository/category_repository.dart';
import 'package:shopping/categories/domain/usecases/category_usecase.dart';
import 'package:shopping/categories/domain/usecases/delete_category_usecase.dart';
import 'package:shopping/categories/domain/usecases/get_category_usecase.dart';
import 'package:shopping/categories/presentation/bloc/category_bloc.dart';
import 'package:shopping/categories/presentation/category_detail/bloc/category_detail_bloc.dart';

final getIt = GetIt.instance;

class Injection {
  static Future<void> init() async {
    //local service
    getIt.registerLazySingleton<LocalStorage>(() => LocalStorage());

    //datasource
    getIt.registerLazySingleton<CategoryDatasource>(
      () => CategoryDatasource(getIt<LocalStorage>()),
    );

    //repository
    getIt.registerLazySingleton<CategoryRepository>(
      () => CategoryRepositoryIml(getIt<CategoryDatasource>()),
    );

    //insert useCase
    getIt.registerLazySingleton<CategoryUseCase>(
      () => CategoryUseCase(getIt<CategoryRepository>()),
    );
    //get useCase
    getIt.registerLazySingleton<GetCategoryUseCase>(
      () => GetCategoryUseCase(getIt<CategoryRepository>()),
    );

    //category bloc
    getIt.registerFactory<CategoryBloc>(
      () => CategoryBloc(getIt<CategoryUseCase>(), getIt<GetCategoryUseCase>()),
    );

    //delete useCase
    getIt.registerLazySingleton<DeleteCategoryUseCase>(
      () => DeleteCategoryUseCase(getIt<CategoryRepository>()),
    );

    //dele bloc
    getIt.registerFactory<CategoryDetailBloc>(
      () => CategoryDetailBloc(
        getIt<DeleteCategoryUseCase>(),
        getIt<GetCategoryUseCase>(),
      ),
    );
  }
}
