import 'package:shopping/categories/domain/entities/category_entity.dart';

abstract class CategoryRepository {
  Future<void> addCategory(CategoryEntity categoryEntity);
  Future<List<CategoryEntity>> getCategory();
  Future<void> deleteCategory(int id);
}
