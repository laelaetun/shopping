import 'package:bloc/bloc.dart';
import 'package:shopping/categories/domain/entities/category_entity.dart';
import 'package:shopping/categories/domain/usecases/delete_category_usecase.dart';
import 'package:shopping/categories/domain/usecases/get_category_usecase.dart';
import 'package:shopping/categories/presentation/category_detail/bloc/category_detail_event.dart';
import 'package:shopping/categories/presentation/category_detail/bloc/category_detail_state.dart';

class CategoryDetailBloc
    extends Bloc<CategoryDetailEvent, CategoryDetailState> {
  final DeleteCategoryUseCase deleteCategoryUseCase;
  final GetCategoryUseCase getCategoryUseCase;
  CategoryDetailBloc(this.deleteCategoryUseCase, this.getCategoryUseCase)
    : super(CategoryDetailInitial()) {
    on<DeleteCategoryEvent>((event, emit) async {
      await deleteCategoryUseCase.call(event.id);
      final categories = await getCategoryUseCase.call();
      emit(CategoryLoaded(categories));
    });
    on<LoadedCategoryEvent>((event, emit) async {
      final categories = await getCategoryUseCase.call();
      emit(CategoryLoaded(categories));
    });
  }
}
