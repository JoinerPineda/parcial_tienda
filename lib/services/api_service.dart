import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String _baseUrl = 'https://fakestoreapi.com';

  // ── GET /products ──────────────────────────────────────────────────────────
  Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/products'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Error al obtener productos: ${response.statusCode}');
    }
  }

  // ── GET /products/{id} ─────────────────────────────────────────────────────
  Future<Product> getProductById(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/products/$id'));

    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Error al obtener el producto: ${response.statusCode}');
    }
  }

  // ── GET /products/categories ───────────────────────────────────────────────
  Future<List<String>> getCategories() async {
    final response =
        await http.get(Uri.parse('$_baseUrl/products/categories'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => e.toString()).toList();
    } else {
      throw Exception('Error al obtener categorías: ${response.statusCode}');
    }
  }

  // ── POST /products ─────────────────────────────────────────────────────────
  Future<int> createProduct(Product product) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/products'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return data['id'] as int;
    } else {
      throw Exception('Error al crear el producto: ${response.statusCode}');
    }
  }

  // ── PUT /products/{id} ─────────────────────────────────────────────────────
  Future<Product> updateProduct(Product product) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/products/${product.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
          'Error al actualizar el producto: ${response.statusCode}');
    }
  }

  // ── DELETE /products/{id} ──────────────────────────────────────────────────
  Future<void> deleteProduct(int id) async {
    final response =
        await http.delete(Uri.parse('$_baseUrl/products/$id'));

    if (response.statusCode != 200) {
      throw Exception('Error al eliminar el producto: ${response.statusCode}');
    }
  }
}
