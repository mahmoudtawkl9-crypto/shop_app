import 'dart:math';

import 'package:dio/dio.dart';

import '../models/product.dart';

class ApiService {
  ApiService() : _dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'));

  final Dio _dio;
  final Random _random = Random();
  int _total = 194;

  Future<List<Product>> getProducts({int? skip}) async {
    final start = skip ?? _random.nextInt(_total - 30);

    final response = await _dio.get(
      '/products',
      queryParameters: {'limit': 30, 'skip': start},
    );

    final data = response.data['products'] as List;

    final total = response.data['total'];
    if (total is int && total > 30) {
      _total = total;
    }

    return data
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}