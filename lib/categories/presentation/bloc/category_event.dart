abstract class CategoryEvent {}

class AddProductEvent extends CategoryEvent {
  final String category_name;

  AddProductEvent(this.category_name);
}

class LoadCategoryEvent extends CategoryEvent {}
