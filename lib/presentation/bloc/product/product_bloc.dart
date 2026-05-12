import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:planify/core/network/dio_service.dart';
import 'package:planify/data/models/product_model.dart';
import 'package:planify/data/repository/product_repository.dart';

part 'product_event.dart';

part 'product_state.dart';

@injectable
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository productRepository;

  ProductBloc({required this.productRepository}) : super(const ProductState()) {
    on<LoadProductEvent>(_onLoadProduct);
    on<RefreshEvent>(_onRefresh);
    on<SearchEvent>(_onSearch);
  }

  Future<void> _onLoadProduct(LoadProductEvent event, Emitter<ProductState> emit) async {
    if (!event.isLoadMore && state.productList.isEmpty) {
      final productList = await productRepository.getProductList();
      if (productList.isNotEmpty) emit(state.copyWith(productList: productList));
      print("productList====>${productList}");
      if (productList.isNotEmpty) return;
    }

    print("apiCall==========================>");

    if (state.isLoadMore) return;
    emit(state.copyWith(isLoadMore: event.isLoadMore));
    Map<String, dynamic> query = {};
    query["limit"] = 10;
    query["skip"] = state.productList.length;
    emit(state.copyWith(isLoading: true));
    final response = await DioService.instance.get('products', queryParams: query);
    final data = response.data["products"];
    List<ProductModel> responseProductList = data.map<ProductModel>((e) => ProductModel.fromJson(e)).toList();

    print("firstModel===>${responseProductList.first.toJson()}");

    await productRepository.insertProductList(responseProductList);

    List<ProductModel> productList = [...state.productList, ...responseProductList];
    emit(state.copyWith(productList: productList, isLoadMore: false, hasReachedMax: responseProductList.isEmpty, isLoading: false));
  }

  Future<void> _onRefresh(RefreshEvent event, Emitter<ProductState> emit) async {
    await productRepository.deleteDB();

    // emit(state.copyWith(productList: [],isLoadMore: false,hasReachedMax: false));

    // same as
    emit(const ProductState());
    add(LoadProductEvent());
  }

  FutureOr<void> _onSearch(SearchEvent event, Emitter<ProductState> emit) {
    var originalList = List<ProductModel>.from(state.productList);
    var filterList = originalList.where((element) {
      final title = element.title?.toLowerCase() ?? '';
      final query = event.searchedProduct.toLowerCase();
      return title.contains(query);
    }).toList();
    emit(state.copyWith(filteredProductList: (event.searchedProduct.isEmpty) ? [] : filterList));
  }
}
