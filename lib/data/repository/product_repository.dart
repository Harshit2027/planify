/*
    Repository Handles
    API call,local db,offline logic,cache strategy
    NOT bloc.
 */

import 'package:planify/core/network/dio_service.dart';
import 'package:planify/data/datasource/local/product_local_datasource.dart';
import 'package:planify/data/models/product_model.dart';

class ProductRepository {
  Future<List<ProductModel>> getProducts({Map<String, dynamic>? query}) async {
    try {
      final response = await DioService.instance.get('products', queryParams: query);

      final data = response.data["products"];

      List<ProductModel> productList = data.map<ProductModel>((e) => ProductModel.fromJson(e)).toList();

      // await SqlHelper.helper.insertProductList(productList);

      return productList;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> saveProductsToLocal(List<ProductModel> products) async {
    await DatabaseService.instance.insertProductList(products);
  }

  Future<List<ProductModel>> getLocalProducts() async {
    return await DatabaseService.instance.getProductList();
  }

  Future<void> clearProducts() async {
    await DatabaseService.instance.deleteDB();
  }
}
