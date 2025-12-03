import 'package:dio/dio.dart';

import '../model/product.dart';

class Repository {
  final _dio = Dio();

  Future<List<Product>> getProductByPageRaw(int page) async {
    var res = await _dio.get("https://api.escuelajs.co/api/v1/products?offset=${(page - 1) * 10}&limit=10");
    var data = (res.data as List).map((e) => Product.fromJson(e)).toList();
    return data;
  }
}