import 'package:shopping/categories/domain/entities/category_entity.dart';
import 'package:shopping/categories/domain/repository/category_repository.dart';

class GetCategoryUseCase {
  final CategoryRepository categoryRepository;
  GetCategoryUseCase(this.categoryRepository);
  Future<List<CategoryEntity>> call() async {
    return await categoryRepository.getCategory();
  }
}
