import 'package:shopping/categories/domain/entities/category_entity.dart';

class CategoryModel extends CategoryEntity {
  CategoryModel({super.id, required super.category_name});
  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(id: map['id'], category_name: map['category_name']);
  }
  Map<String, dynamic> toMap() {
    return {'id': id, 'category_name': category_name};
  }

  factory CategoryModel.fromEntity(CategoryEntity categoryEntity) {
    return CategoryModel(
      id: categoryEntity.id,
      category_name: categoryEntity.category_name,
    );
  }
  CategoryEntity toEntity() {
    return CategoryEntity(id: id, category_name: category_name);
  }
}
