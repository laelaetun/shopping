import 'package:shopping/categories/domain/entities/category_entity.dart';

abstract class CategoryState {}

class CategoryInitial extends CategoryState {}

class CategoryLoaded extends CategoryState {
  final List<CategoryEntity> category;

  CategoryLoaded(this.category);
}
