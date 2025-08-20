import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditProductPage extends StatefulWidget {
  final Map<String, dynamic> product;

  EditProductPage({required this.product});

  @override
  _EditProductPageState createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  late TextEditingController nameController;
  late TextEditingController descriptionController;
  late TextEditingController quantityController;
  late TextEditingController priceController;
  String message = '';

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.product['item_name']);
    descriptionController = TextEditingController(text: widget.product['description']);
    quantityController = TextEditingController(text: widget.product['quantity'].toString());
    priceController = TextEditingController(text: widget.product['price'].toString());
  }

  Future<void> updateProduct() async {
    final response = await http.post(
      Uri.parse('http://10.0.2.2/petshop_api/update_product.php'),
      body: {
        'id': widget.product['id'].toString(),
        'item_name': nameController.text,
        'description': descriptionController.text,
        'quantity': quantityController.text,
        'price': priceController.text,
      },
    );

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      if (jsonResponse['status'] == 'success') {
        Navigator.pop(context, true);
      } else {
        setState(() {
          message = jsonResponse['message'];
        });
      }
    } else {
      setState(() {
        message = 'Error: Unable to connect to the server';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Product'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Container(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Text(
                'Edit Product ',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurpleAccent,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildTextField(nameController, 'Product Name', Icons.edit),
            SizedBox(height: 12),
            _buildTextField(descriptionController, 'Description', Icons.description),
            SizedBox(height: 12),
            _buildTextField(quantityController, 'Quantity', Icons.format_list_numbered, TextInputType.number),
            SizedBox(height: 12),
            _buildTextField(priceController, 'Price', Icons.attach_money, TextInputType.number),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: updateProduct,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent,
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('Update Product'),
            ),
            if (message.isNotEmpty) ...[
              SizedBox(height: 20),
              Text(
                message,
                style: TextStyle(color: Colors.red, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, [TextInputType keyboardType = TextInputType.text]) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.deepPurpleAccent),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
        ),
        keyboardType: keyboardType,
      ),
    );
  }
}
