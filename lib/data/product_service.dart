import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

class ProductService {
  static const String _path = 'assets/data/products.json';

  static Future<List<Product>> loadProducts() async {
    final jsonString = await rootBundle.loadString(_path);
    final Map<String, dynamic> body = jsonDecode(jsonString);
    final List<dynamic> data = body['data'];
    return data
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
