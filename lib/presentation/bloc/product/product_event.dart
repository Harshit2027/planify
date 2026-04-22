part of 'product_bloc.dart';

abstract class ProductEvent {}

class LoadProductEvent extends ProductEvent{
  final bool isLoadMore;
  LoadProductEvent({this.isLoadMore=false});
}

class RefreshEvent extends ProductEvent{}

class SearchEvent extends ProductEvent{
  final String searchedProduct;
  SearchEvent({required this.searchedProduct});
}
