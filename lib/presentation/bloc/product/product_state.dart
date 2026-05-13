part of 'product_bloc.dart';

class ProductState extends Equatable {
  final List<ProductModel> productList;
  final List<ProductModel> filteredProductList;
  final bool isLoadingMore;
  final bool hasReachedMax;
  final bool isLoading;
  final String? errorMessage;

  const ProductState({this.productList=const<ProductModel>[],this.isLoadingMore=false,this.hasReachedMax=false,this.isLoading=false,this.filteredProductList=const<ProductModel>[], this.errorMessage,});

  @override
  List<Object?> get props => [productList,isLoadingMore,hasReachedMax,isLoading,filteredProductList,errorMessage];

  ProductState copyWith({
    List<ProductModel>? productList,
    List<ProductModel>? filteredProductList,
    bool? isLoadingMore,
    bool? hasReachedMax,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ProductState(
      productList: productList ?? this.productList,
      filteredProductList: filteredProductList ?? this.filteredProductList,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
