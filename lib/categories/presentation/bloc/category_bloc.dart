import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping/categories/domain/entities/category_entity.dart';
import 'package:shopping/categories/domain/usecases/category_usecase.dart';
import 'package:shopping/categories/domain/usecases/get_category_usecase.dart';
import 'package:shopping/categories/presentation/bloc/category_event.dart';
import 'package:shopping/categories/presentation/bloc/category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryUseCase categoryUseCase;
  final GetCategoryUseCase getCategoryUseCase;

  CategoryBloc(this.categoryUseCase, this.getCategoryUseCase)
    : super(CategoryInitial()) {
    on<AddProductEvent>((event, emit) async {
      final product = CategoryEntity(category_name: event.category_name);

      await categoryUseCase.call(product);

      final categories = await getCategoryUseCase.call();

      emit(CategoryLoaded(categories));
    });
    on<LoadCategoryEvent>((event, emit) async {
      final categories = await getCategoryUseCase.call();

      emit((CategoryLoaded(categories)));
    });
  }
}
