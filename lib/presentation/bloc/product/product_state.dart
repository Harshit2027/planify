part of 'product_bloc.dart';

class ProductState extends Equatable {
  final List<ProductModel> productList;
  final List<ProductModel> filteredProductList;
  final bool isLoadMore;
  final bool hasReachedMax;
  final bool isLoading;

  const ProductState({this.productList=const<ProductModel>[],this.isLoadMore=false,this.hasReachedMax=false,this.isLoading=false,this.filteredProductList=const<ProductModel>[],});

  @override
  List<Object?> get props => [productList,isLoadMore,hasReachedMax,isLoading,filteredProductList];

  ProductState copyWith({
    List<ProductModel>? productList,
    List<ProductModel>? filteredProductList,
    bool? isLoadMore,
    bool? hasReachedMax,
    bool? isLoading,
  }) {
    return ProductState(
      productList: productList ?? this.productList,
      filteredProductList: filteredProductList ?? this.filteredProductList,
      isLoadMore: isLoadMore ?? this.isLoadMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
