import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:planify/core/network/dio_service.dart';
import 'package:planify/data/datasource/local/product_local_datasource.dart';
import 'package:planify/data/models/product_model.dart';

part 'product_event.dart';

part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc(super.initialState) {
    on<LoadProductEvent>(_onLoadProduct);
    on<RefreshEvent>(_onRefresh);
  }

  Future<void> _onLoadProduct(LoadProductEvent event, Emitter<ProductState> emit) async {

    if (state.isLoadMore) return;
    emit(state.copyWith(isLoadMore: event.isLoadMore));
    Map<String, dynamic> query = {};
    query["limit"] = 10;
    query["skip"] = state.productList.length;
    emit(state.copyWith(isLoading: true));
    final response = await DioService.instance.get('${baseUrl}products', queryParams: query);
    final data = response.data["products"];
    List<ProductModel> responseProductList = data.map<ProductModel>((e) => ProductModel.fromJson(e)).toList();

    List<ProductModel> productList = [...state.productList, ...responseProductList];
    emit(state.copyWith(productList: productList,isLoadMore: false,hasReachedMax: responseProductList.isEmpty,isLoading: false));
  }

  Future<void> _onRefresh(RefreshEvent event, Emitter<ProductState> emit) async {
    // emit(state.copyWith(productList: [],isLoadMore: false,hasReachedMax: false));

    // same as
    emit(const ProductState());
    await SqlHelper.helper.deleteDB();
    add(LoadProductEvent());
  }
}
