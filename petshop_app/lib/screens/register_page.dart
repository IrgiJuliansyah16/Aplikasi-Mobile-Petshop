import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'login_page.dart'; // Import halaman login

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  String message = '';
  bool registered = false;

  Future<void> register() async {
    // Validasi input
    if (usernameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      setState(() {
        message = 'Please fill in all fields';
      });
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      setState(() {
        message = 'Passwords do not match';
      });
      return;
    }

    try {
      final response = await http.post(
        Uri.parse('http://10.0.2.2/petshop_api/register.php'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'email': emailController.text,
          'username': usernameController.text,
          'password': passwordController.text,
        },
      );

      if (response.statusCode == 200) {
        try {
          var jsonResponse = jsonDecode(response.body);
          if (jsonResponse['status'] == 'success') {
            setState(() {
              registered = true;
              message = 'Registration successful!';
            });
            // Hapus teks dari TextEditingController
            emailController.clear();
            usernameController.clear();
            passwordController.clear();
            confirmPasswordController.clear();
            // Navigasi ke halaman login setelah beberapa detik
            Future.delayed(Duration(seconds: 2), () {
              navigateToLogin();
            });
          } else {
            setState(() {
              message = jsonResponse['message'] ?? 'Registration failed';
            });
          }
        } catch (e) {
          setState(() {
            message = 'Error parsing response: ${e.toString()}';
          });
        }
      } else {
        setState(() {
          message = 'Server error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        message = 'Network error: ${e.toString()}';
      });
    }
  }

  void navigateToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bg.jpg'), // Gambar latar belakang
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black.withOpacity(0.6), Colors.black.withOpacity(0.3)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Image.asset(
                          'assets/images/logoo.png',
                          height: 250,
                          width: 250,
                        ),
                        SizedBox(height: 20), // Mengurangi jarak antara logo dan textbox
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(
                            children: [
                              SizedBox(height: 20),
                              TextField(
                                controller: usernameController,
                                decoration: InputDecoration(
                                  labelText: 'Username',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  prefixIcon: Icon(Icons.person),
                                  filled: true,
                                  fillColor: Colors.white,
                                ),
                              ),
                              SizedBox(height: 20),
                              TextField(
                                controller: emailController,
                                decoration: InputDecoration(
                                  labelText: 'Email',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  prefixIcon: Icon(Icons.email),
                                  filled: true,
                                  fillColor: Color.fromARGB(255, 134, 230, 214),
                                ),
                              ),
                              SizedBox(height: 20),
                              TextField(
                                controller: passwordController,
                                obscureText: true,
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  prefixIcon: Icon(Icons.lock),
                                  filled: true,
                                  fillColor: Colors.white,
                                ),
                              ),
                              SizedBox(height: 20),
                              TextField(
                                controller: confirmPasswordController,
                                obscureText: true,
                                decoration: InputDecoration(
                                  labelText: 'Confirm Password',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  prefixIcon: Icon(Icons.lock),
                                  filled: true,
                                  fillColor: Color.fromARGB(255, 134, 230, 214),
                                ),
                              ),
                              SizedBox(height: 20),
                              ElevatedButton(
                                onPressed: register,
                                child: Text('Register'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color.fromARGB(255, 4, 60, 105), // Latar belakang tombol
                                  foregroundColor: Colors.white, // Warna teks tombol
                                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                  shadowColor: Colors.black.withOpacity(0.5),
                                  elevation: 5,
                                  textStyle: TextStyle(fontSize: 16),
                                ),
                              ),
                              if (registered)
                                Column(
                                  children: [
                                    SizedBox(height: 20),
                                    Text(
                                      'Registration successful!',
                                      style: TextStyle(color: Colors.green),
                                    ),
                                    SizedBox(height: 10),
                                  ],
                                ),
                              if (message.isNotEmpty) ...[
                                SizedBox(height: 20),
                                Text(
                                  message,
                                  style: TextStyle(color: Colors.red),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextButton(
                  onPressed: navigateToLogin,
                  child: Text('Sudah Punya Akun? Login Disini.'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.blue, // Warna teks
                    textStyle: TextStyle(decoration: TextDecoration.underline),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
