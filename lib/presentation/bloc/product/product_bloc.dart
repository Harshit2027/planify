import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:planify/core/network/dio_service.dart';
import 'package:planify/data/datasource/local/product_local_datasource.dart';
import 'package:planify/data/models/product_model.dart';
import 'package:planify/data/repository/product_repository.dart';

part 'product_event.dart';

part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;

  ProductBloc(this.repository) : super(const ProductState()) {
    on<LoadProductEvent>(_onLoadProduct);
    on<RefreshEvent>(_onRefresh);
    on<SearchEvent>(_onSearch);
  }

  Future<void> _onLoadProduct(LoadProductEvent event, Emitter<ProductState> emit) async {
    try {
      /// Prevent multiple pagination calls
      if (state.isLoadingMore) return;

      /// STEP 1 → Load local data instantly
      if (!event.isLoadMore && state.productList.isEmpty) {
        final localProducts = await repository.getLocalProducts();

        if (localProducts.isNotEmpty) {
          emit(state.copyWith(productList: localProducts, isLoading: false));

          debugPrint("Loaded products from local database");
        }
      }

      /// STEP 2 → Start loader
      emit(state.copyWith(isLoadingMore: event.isLoadMore, isLoading: true, errorMessage: null));

      /// STEP 3 → API query
      Map<String, dynamic> query = {"limit": 10, "skip": event.isLoadMore ? state.productList.length : 0};

      /// STEP 4 → Fetch remote products
      final responseProducts = await repository.getProducts(query: query);

      /// STEP 5 → Save fresh products locally
      if (!event.isLoadMore) {
        await repository.clearProducts();
      }

      await repository.saveProductsToLocal(responseProducts);

      /// STEP 6 → Merge products properly
      List<ProductModel> updatedProducts;

      if (event.isLoadMore) {
        /// Pagination → append
        updatedProducts = [...state.productList, ...responseProducts];
      } else {
        /// Fresh API → replace
        updatedProducts = responseProducts;
      }

      /// STEP 7 → Emit final state
      emit(state.copyWith(productList: updatedProducts, isLoadingMore: false, isLoading: false, hasReachedMax: responseProducts.isEmpty));
    } catch (e) {
      emit(state.copyWith(isLoadingMore: false, isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onRefresh(RefreshEvent event, Emitter<ProductState> emit) async {
    await DatabaseService.instance.deleteDB();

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
