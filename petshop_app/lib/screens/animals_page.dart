import 'package:flutter/material.dart';
import 'home_screen.dart'; // Ensure HomeScreen is a widget class
import 'product_page.dart'; // Ensure ProductPage is a widget class
import 'profile_page.dart'; // Ensure ProfilePage is a widget class
import 'about_page.dart';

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

class AnimalsPage extends StatefulWidget {
  @override
  _AnimalsPageState createState() => _AnimalsPageState();
}

class _AnimalsPageState extends State<AnimalsPage> {
  final List<Map<String, String>> animals = [
    {
      'name': 'Lion',
      'description':
          'Lions are large cats known for their strength and majestic appearance. They live in Africa and parts of Asia.',
    },
    {
      'name': 'Elephant',
      'description':
          'Elephants are the largest land animals on Earth, known for their intelligence and strong social bonds. They are found in Africa and Asia.',
    },
    {
      'name': 'Giraffe',
      'description':
          'Giraffes are the tallest land animals, recognized by their long necks and legs. They live in Africa and are known for their unique patterns.',
    },
    {
      'name': 'Tiger',
      'description':
          'Tigers are powerful and majestic big cats native to Asia. They are known for their distinctive orange coat with black stripes.',
    },
    {
      'name': 'Zebra',
      'description':
          'Zebras are African equines known for their distinctive black and white stripes. They live in herds and are known for their social behavior.',
    },
    {
      'name': 'Panda',
      'description':
          'Pandas are native to China and are known for their black and white fur. They primarily eat bamboo and are considered a symbol of conservation.',
    },
    {
      'name': 'Kangaroo',
      'description':
          'Kangaroos are marsupials native to Australia. They are known for their powerful hind legs and large tail, which they use for balance.',
    },
    {
      'name': 'Penguin',
      'description':
          'Penguins are flightless birds that are mostly found in the Southern Hemisphere. They are known for their tuxedo-like appearance and swimming abilities.',
    },
    {
      'name': 'Koala',
      'description':
          'Koalas are marsupials native to Australia, known for their fluffy ears and large noses. They spend most of their lives in eucalyptus trees.',
    },
    {
      'name': 'Hippopotamus',
      'description':
          'Hippos are large, semi-mammalian mammals found in Africa. They are known for their large size and spend much of their time in water to keep cool.',
    },
  ];

  final List<Color> cardColors = [
    Color.fromARGB(255, 134, 230, 214),
    Color.fromRGBO(252, 252, 252, 1),
  ];

  void _showAnimalDescription(String name, String description) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(name),
          content: Text(description),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('OK'),
            ),
          ],
        );
      },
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
              Color.fromARGB(255, 134, 230, 214),
              Color.fromRGBO(82, 184, 236, 1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )),
          child: AppBar(
            title: Text('Animals'),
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
              )),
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
      body: ListView.builder(
        itemCount: animals.length,
        itemBuilder: (context, index) {
          final animal = animals[index];
          return GestureDetector(
            onTap: () =>
                _showAnimalDescription(animal['name']!, animal['description']!),
            child: Card(
              elevation: 5, // Adjusted elevation
              margin:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: cardColors[index % cardColors.length], // Alternates colors
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      animal['name']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: cardColors[index % cardColors.length] ==
                                Colors.blueGrey
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    SizedBox(height: 8), // Space between title and description
                    // Hide the description from the list
                    Text(
                      'Tap for details',
                      style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
