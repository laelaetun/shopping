import 'package:shopping/application/storage/local_storage.dart';
import 'package:shopping/categories/data/model/category_model.dart';

class CategoryDatasource {
  final LocalStorage localStorage;
  CategoryDatasource(this.localStorage);
  Future<void> insertCategory(CategoryModel category) async {
    final db = await localStorage.database;
    await db.insert('categories', category.toMap());
  }

  Future<List<CategoryModel>> retrieveCategory() async {
    final db = await localStorage.database;
    final data = await db.query('categories');
    return await data.map((e) => CategoryModel.fromMap(e)).toList();
  }

  Future<void> deleteCategory(int id) async {
    final db = await localStorage.database;
    await db.delete('categories', where: 'id=?', whereArgs: [id]);
  }
}
