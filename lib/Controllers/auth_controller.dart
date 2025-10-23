import 'dart:convert';
import 'package:ecommerce_flutter/Models/user.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AuthController with ChangeNotifier {
  String? _token;
  User? _user;

  String? get token => _token;
  User? get user => _user;

  final String baseUrl = 'https://app-2024111939.azurewebsites.net/api/auth';

  // Login
  Future<bool> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      _token = data['token'];
      notifyListeners();
      return true;
    } else {
      return false;
    }
  }

  // Registro
  Future<bool> register(String username, String password, {String role = "Customer"}) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password, 'role': role}),
    );

    return response.statusCode == 200;
  }
}
