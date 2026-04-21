part of 'product_bloc.dart';

class ProductState extends Equatable {
  final ProductModel? productModel;

  const ProductState({this.productModel});

  @override
  List<Object?> get props => [productModel];

  ProductState copyWith({ProductModel? productModel}) {
    return ProductState(productModel: productModel ?? this.productModel);
  }
}
