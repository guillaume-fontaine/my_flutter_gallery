
import 'package:flutter/material.dart';
import '../widgets/image_card.dart';

class HomePage extends StatelessWidget {
  final List<String> imagePaths;
  final Set<String> favoriteImagePaths;
  final Function(String) onToggleFavorite;

  const HomePage({
    super.key,
    required this.imagePaths,
    required this.favoriteImagePaths,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Bienvenue dans ma Galerie Flutter'),
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8.0,
          mainAxisSpacing: 8.0,
        ),
        itemCount: imagePaths.length,
        itemBuilder: (context, index) {
          final imagePath = imagePaths[index];
          return ImageCard(
            imagePath: imagePath,
            isFavorite: favoriteImagePaths.contains(imagePath),
            onToggleFavorite: () => onToggleFavorite(imagePath),
          );
        },
      ),
    );
  }
}
