import 'package:injectable/injectable.dart';
import 'package:planify/data/datasource/local/product_local_datasource.dart';
import 'package:planify/data/models/product_model.dart';

abstract class ProductRepository {
  Future<List<ProductModel>> getProductList();
  Future<void> insertProductList(List<ProductModel> productList);
  Future<void> deleteDB();
}

@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  final SqlHelper sqlHelper;

  ProductRepositoryImpl({required this.sqlHelper});

  @override
  Future<List<ProductModel>> getProductList() {
    return sqlHelper.getProductList();
  }

  @override
  Future<void> insertProductList(List<ProductModel> productList) {
    return sqlHelper.insertProductList(productList);
  }

  @override
  Future<void> deleteDB() {
    return sqlHelper.deleteDB();
  }
}
