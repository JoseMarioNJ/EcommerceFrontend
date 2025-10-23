import 'dart:convert';
import 'package:ecommerce_flutter/Models/product.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class StockController with ChangeNotifier {
  final String baseUrl = 'https://TU_BACKEND.azurewebsites.net/api/stock';
  List<Product> _products = [];

  List<Product> get products => _products;

  final String? token;

  StockController({this.token});

  // Obtener productos
  Future<void> fetchProducts() async {
    final response = await http.get(
      Uri.parse('$baseUrl'),
      headers: token != null ? {'Authorization': 'Bearer $token'} : {},
    );

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      _products = data.map((e) => Product.fromJson(e)).toList();
      notifyListeners();
    } else {
      throw Exception('Error al obtener productos');
    }
  }

  // Obtener stock de un producto
  Future<int> getStock(int productId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/$productId'),
      headers: token != null ? {'Authorization': 'Bearer $token'} : {},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Error al obtener stock');
    }
  }
}
