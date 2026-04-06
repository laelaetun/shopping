import 'package:shopping/categories/domain/entities/category_entity.dart';
import 'package:shopping/categories/domain/repository/category_repository.dart';

class CategoryUseCase {
  final CategoryRepository categoryRepository;
  CategoryUseCase(this.categoryRepository);
  Future<void> call(CategoryEntity categoryEntity) async {
    await categoryRepository.addCategory(categoryEntity);
  }
}
