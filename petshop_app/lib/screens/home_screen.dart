import 'package:flutter/material.dart';
import 'product_page.dart'; // Import halaman produk
import 'profile_page.dart'; // Import halaman profil
import 'about_page.dart';
import 'animals_page.dart';

void main() {
  runApp(PetShopApp());
}

class PetShopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IJ PetShop',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('IJ PetShop'),
        backgroundColor: const Color.fromARGB(255, 0, 255, 230), // Ubah warna AppBar di sini
        automaticallyImplyLeading: false, // Menghilangkan tombol kembali
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bg.jpg'), // Path to your background image
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: <Widget>[
            SizedBox(height: 20.0), // Memberi jarak dari atas
            Center(
              child: Text(
                'Selamat Datang di PetShop!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 255, 255, 255), // Ubah warna teks di sini
                  letterSpacing: 2.0, // Memberi jarak antar huruf
                ),
              ),
            ),
            SizedBox(height: 20.0),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                padding: EdgeInsets.all(16.0), // Memberi padding di sekeliling GridView
                children: <Widget>[
                  MenuCard(
                    icon: Icons.shopping_cart,
                    text: 'Product',
                    color: Colors.orangeAccent, // Ubah warna ikon di sini
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProductPage()),
                      );
                    },
                  ),
                  MenuCard(
                    icon: Icons.pets,
                    text: 'Hewan Peliharaan',
                    color: Colors.pinkAccent,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AnimalsPage()),
                      );
                    }, // Ubah warna ikon di sini
                  ),
                  MenuCard(
                    icon: Icons.person,
                    text: 'Profile',
                    color: Colors.blueAccent,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProfilePage()),
                      );
                    },
                  ),
                  MenuCard(
                    icon: Icons.info,
                    text: 'Tentang',
                    color: Colors.greenAccent,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AboutPage()),
                      );
                    }, // Ubah warna ikon di sini
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback? onTap;
  final Color color; // Tambahkan parameter warna

  MenuCard({
    required this.icon,
    required this.text,
    this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8.0),
      elevation: 5, // Tambahkan elevasi untuk memberikan efek bayangan
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0), // Tambahkan border radius
      ),
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color.withOpacity(0.8),
                color
              ], // Tambahkan gradien warna
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius:
                BorderRadius.circular(10.0), // Tambahkan border radius
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(icon, size: 50, color: Colors.white), // Ubah warna ikon di sini
              SizedBox(height: 8.0),
              Text(
                text,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white, // Ubah warna teks di sini
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
