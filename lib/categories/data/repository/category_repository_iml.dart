import 'package:shopping/categories/data/datasource/category_datasource.dart';
import 'package:shopping/categories/data/model/category_model.dart';
import 'package:shopping/categories/domain/entities/category_entity.dart';

import 'package:shopping/categories/domain/repository/category_repository.dart';

class CategoryRepositoryIml implements CategoryRepository {
  final CategoryDatasource categoryDatasource;
  CategoryRepositoryIml(this.categoryDatasource);

  @override
  Future<void> addCategory(categoryEntity) async {
    final insetData = CategoryModel(
      category_name: categoryEntity.category_name,
    );
    await categoryDatasource.insertCategory(insetData);
  }

  @override
  Future<List<CategoryEntity>> getCategory() async {
    return await categoryDatasource.retrieveCategory();
  }

  @override
  Future<void> deleteCategory(int id) async {
    await categoryDatasource.deleteCategory(id);
  }
}
