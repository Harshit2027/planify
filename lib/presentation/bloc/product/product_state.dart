part of 'product_bloc.dart';

class ProductState extends Equatable {
  final List<ProductModel> productList;
  final bool isLoadMore;
  final bool hasReachedMax;
  final bool isLoading;

  const ProductState({this.productList=const<ProductModel>[],this.isLoadMore=false,this.hasReachedMax=false,this.isLoading=false});

  @override
  List<Object?> get props => [productList,isLoadMore,hasReachedMax,isLoading];

  ProductState copyWith({
    List<ProductModel>? productList,
    bool? isLoadMore,
    bool? hasReachedMax,
    bool? isLoading,
  }) {
    return ProductState(
      productList: productList ?? this.productList,
      isLoadMore: isLoadMore ?? this.isLoadMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
