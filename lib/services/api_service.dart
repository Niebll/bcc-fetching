import 'package:bcc_fetch/model/product_model.dart';
import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();

  Future<List<dynamic>> getProducts() async {
    final response = await dio.get('https://fakestoreapi.com/products');
    print(response.data);

    return response.data;
  }

    Future<List<ProductModel>> getProductswithModel() async {
      final response = await dio.get('https://fakestoreapi.com/products');
      print(response.data);
      List data = response.data;
      return data.map((json) => ProductModel.fromJson(json)).toList();
    }
}
