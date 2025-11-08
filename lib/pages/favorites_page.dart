
import 'package:flutter/material.dart';
import '../widgets/image_card.dart';

class FavoritesPage extends StatelessWidget {
  final Set<String> favoriteImagePaths;
  final Function(String) onToggleFavorite;

  const FavoritesPage({
    super.key,
    required this.favoriteImagePaths,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final favoriteImages = favoriteImagePaths.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('${favoriteImages.length} favoris'),
      ),
      body: favoriteImages.isEmpty
          ? const Center(
              child: Text('Aucun favori pour le moment'),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(8.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: favoriteImages.length,
              itemBuilder: (context, index) {
                final imagePath = favoriteImages[index];
                return ImageCard(
                  imagePath: imagePath,
                  isFavorite: true,
                  onToggleFavorite: () => onToggleFavorite(imagePath),
                );
              },
            ),
    );
  }
}
