import 'package:flutter/material.dart';
import 'home_screen.dart'; // Ensure HomeScreen is a widget class
import 'product_page.dart'; // Ensure ProductPage is a widget class
import 'profile_page.dart'; // Ensure ProfilePage is a widget class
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
        backgroundColor:
            const Color.fromARGB(255, 0, 255, 230), // Ubah warna AppBar di sini
        automaticallyImplyLeading: false, // Menghilangkan tombol kembali
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
                'assets/images/bg.jpg'), // Path to your background image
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
                  color: const Color.fromARGB(
                      255, 255, 255, 255), // Ubah warna teks di sini
                  letterSpacing: 2.0, // Memberi jarak antar huruf
                ),
              ),
            ),
            SizedBox(height: 20.0),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                padding: EdgeInsets.all(
                    16.0), // Memberi padding di sekeliling GridView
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
              Icon(icon,
                  size: 50, color: Colors.white), // Ubah warna ikon di sini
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

class AboutPage extends StatefulWidget {
  @override
  _AboutPageState createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _navigateToPage(Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.grey[400]!,
                Colors.blueGrey,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: AppBar(
            title: Text('About Us'),
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(255, 134, 230, 214),
                    Color.fromRGBO(82, 184, 236, 1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.blue),
              title: Text('Home'),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart, color: Colors.green),
              title: Text('Products'),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => ProductPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.pets, color: Colors.orange),
              title: Text('Animals'),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => AnimalsPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.person, color: Colors.purple),
              title: Text('Profile'),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => ProfilePage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.info, color: Colors.red),
              title: Text('About'),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => AboutPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bg.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: <Widget>[
                Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 16.0),
                  color: Colors.white70, // Change the color here
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedText(
                          text: 'About PetShop',
                          animation: _animation,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                            color: Colors.teal,
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'About IJ Petshop',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(height: 16),
                        Container(
                          height: 200,
                          child: ListWheelScrollView(
                            itemExtent: 80,
                            children: [
                              SlideItem(
                                icon: Icons.star,
                                color: Colors.yellow[700] ?? Colors.yellow,
                                text:
                                    'Premium Quality Products: From super-premium food that makes your pets drool to stylish accessories that make them Instagram stars, we have it all!',
                              ),
                              SlideItem(
                                icon: Icons.thumb_up,
                                color: Colors.blue,
                                text:
                                    'Customer Satisfaction: Our mission is simple - to provide top-notch products and services that make pet lovers smile from ear to ear.',
                              ),
                              SlideItem(
                                icon: Icons.local_shipping,
                                color: Colors.green,
                                text:
                                    'Fast and Reliable Service: We ensure that your orders reach you promptly and safely, so you can focus on making your pets happy.',
                              ),
                              SlideItem(
                                icon: Icons.pets,
                                color: Colors.orange,
                                text:
                                    'Pet Care Expertise: We provide expert advice and tips to help you take the best care of your furry, feathered, or scaled friends.',
                              ),
                              SlideItem(
                                icon: Icons.handshake,
                                color: Colors.purple,
                                text:
                                    'Community Engagement: We are passionate about supporting local pet communities and organizations to make a difference together.',
                              ),
                              SlideItem(
                                icon: Icons.eco,
                                color: Colors.teal,
                                text:
                                    'Eco-Friendly Practices: We are committed to sustainable practices to ensure a better planet for all pets and their owners.',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AnimatedText extends StatelessWidget {
  final String text;
  final Animation<double> animation;
  final TextStyle style;

  AnimatedText({
    required this.text,
    required this.animation,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: Text(
        text,
        style: style,
      ),
    );
  }
}

class SlideItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;

  SlideItem({
    required this.icon,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Icon(icon, color: color, size: 40),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
