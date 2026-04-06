import 'package:shopping/categories/domain/entities/category_entity.dart';

abstract class CategoryDetailState {}

final class CategoryDetailInitial extends CategoryDetailState {}

final class CategoryDeleted extends CategoryDetailState {
  int? id;
  CategoryDeleted(this.id);
}

final class CategoryLoaded extends CategoryDetailState {
  final List<CategoryEntity> category;
  CategoryLoaded(this.category);
}
