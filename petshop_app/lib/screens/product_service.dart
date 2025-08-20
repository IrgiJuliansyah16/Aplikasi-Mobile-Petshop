import 'package:http/http.dart' as http;
import 'dart:convert';

class ProductService {
  static const String baseUrl = 'http://10.0.2.2/petshop_api/';

  static Future<bool> deleteProduct(String productName) async {
    final response = await http.post(
      Uri.parse(baseUrl + 'delete_product.php'),
      body: {'product_name': productName},
    );

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      if (jsonResponse['status'] == 'success') {
        return true;
      } else {
        throw Exception('Failed to delete product: ${jsonResponse['message']}');
      }
    } else {
      throw Exception('Failed to delete product. Server returned status code: ${response.statusCode}');
    }
  }
}
