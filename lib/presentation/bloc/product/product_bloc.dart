import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:planify/core/network/dio_service.dart';
import 'package:planify/data/models/product_model.dart';

part 'product_event.dart';

part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc(super.initialState) {
    // on<ProductEvent>((event, emit) {});
    on<LoadProductEvent>(_onLoadProduct);
  }

  Future<void> _onLoadProduct(LoadProductEvent event, Emitter<ProductState> emit) async {
    final response = await DioService.instance.get('${baseUrl}products/1');
    final data = response.data;
    var productModel = ProductModel.fromJson(data);
    debugPrint("model===>${productModel.toJson()}");
    emit(state.copyWith(productModel: productModel));
  }
}
