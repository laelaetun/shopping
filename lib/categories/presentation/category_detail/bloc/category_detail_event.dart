abstract class CategoryDetailEvent {}

class DeleteCategoryEvent extends CategoryDetailEvent {
  int id;
  DeleteCategoryEvent(this.id);
}

class LoadedCategoryEvent extends CategoryDetailEvent {}
