abstract class ProductEvent {}

class LoadProducts extends ProductEvent {}

class FilterProducts extends ProductEvent {
  final String query;

  FilterProducts(this.query);
}

class ChangePage extends ProductEvent {
  final int pageIndex;

  ChangePage(this.pageIndex);
}
