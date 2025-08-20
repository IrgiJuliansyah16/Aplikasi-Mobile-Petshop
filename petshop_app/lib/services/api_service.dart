import 'package:http/http.dart' as http;
import 'dart:convert';

class APIService {
  static const String baseUrl = 'http://192.168.1.22/petshop_api/'; // Updated base URL

  static Future<List<dynamic>> fetchProducts() async {
    final response = await http.get(Uri.parse(baseUrl + 'read_products.php')); // Adjusted endpoint

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<bool> addProduct(Map<String, dynamic> product) async {
    final response = await http.post(
      Uri.parse(baseUrl + 'create_product.php'), // Adjusted endpoint
      body: jsonEncode(product),
      headers: {"Content-Type": "application/json"}, // Set content type to JSON
    );

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      return jsonResponse['status'] == 'success';
    } else {
      throw Exception('Failed to add product');
    }
  }

  static Future<bool> updateProduct(Map<String, dynamic> product) async {
    final response = await http.post(
      Uri.parse(baseUrl + 'update_product.php'), // Adjusted endpoint
      body: jsonEncode(product),
      headers: {"Content-Type": "application/json"}, // Set content type to JSON
    );

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      return jsonResponse['status'] == 'success';
    } else {
      throw Exception('Failed to update product');
    }
  }

  static Future<bool> deleteProduct(int id) async {
    final response = await http.post(
      Uri.parse(baseUrl + 'delete_product.php'), // Adjusted endpoint
      body: jsonEncode({'id': id}),
      headers: {"Content-Type": "application/json"}, // Set content type to JSON
    );

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      return jsonResponse['status'] == 'success';
    } else {
      throw Exception('Failed to delete product');
    }
  }
}
