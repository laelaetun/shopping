import 'package:shopping/categories/domain/repository/category_repository.dart';

class DeleteCategoryUseCase {
  final CategoryRepository categoryRepository;
  DeleteCategoryUseCase(this.categoryRepository);
  Future<void> call(int id) async {
    await categoryRepository.deleteCategory(id);
  }
}
