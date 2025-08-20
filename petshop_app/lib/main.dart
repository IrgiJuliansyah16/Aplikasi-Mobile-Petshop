import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/register_page.dart';
import 'screens/product_page.dart'; // Updated import path
import 'screens/profile_page.dart';
import 'screens/about_page.dart'; 
import 'screens/animals_page.dart';// Import the ProfilePage

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Petshop App', // Updated app title
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/login',
      routes: {
        
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/products': (context) => ProductPage(), // Updated route
        '/profile': (context) => ProfilePage(), // Added route for ProfilePage
      },
    );
  }
}
