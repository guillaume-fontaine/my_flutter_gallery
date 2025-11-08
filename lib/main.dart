
import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/favorites_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Gallery',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final Set<String> _favoriteImagePaths = {};

  final List<String> _imagePaths = [
    'assets/images/Gemini_Generated_Image_9kuozi9kuozi9kuo.png',
    'assets/images/Gemini_Generated_Image_aajik3aajik3aaji.png',
    'assets/images/Gemini_Generated_Image_w8d831w8d831w8d8.png',
    'assets/images/Gemini_Generated_Image_wiwv0nwiwv0nwiwv.png',
    'assets/images/Gemini_Generated_Image_wsmkjswsmkjswsmk.png',
    'assets/images/Gemini_Generated_Image_wz8ngdwz8ngdwz8n.png',
  ];

  void _toggleFavorite(String imagePath) {
    setState(() {
      if (_favoriteImagePaths.contains(imagePath)) {
        _favoriteImagePaths.remove(imagePath);
      } else {
        _favoriteImagePaths.add(imagePath);
      }
    });
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePage(
        imagePaths: _imagePaths,
        favoriteImagePaths: _favoriteImagePaths,
        onToggleFavorite: _toggleFavorite,
      ),
      FavoritesPage(
        favoriteImagePaths: _favoriteImagePaths,
        onToggleFavorite: _toggleFavorite,
      ),
      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Galerie',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favoris',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
