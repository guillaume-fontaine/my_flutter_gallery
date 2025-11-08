
import 'package:flutter/material.dart';

class ImageCard extends StatelessWidget {
  final String imagePath;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const ImageCard({
    super.key,
    required this.imagePath,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggleFavorite,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
          side: BorderSide(
            color: isFavorite ? Colors.red : Colors.transparent,
            width: 2,
          ),
        ),
        child: Stack(
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
            if (isFavorite)
              const Positioned(
                top: 8,
                right: 8,
                child: Icon(
                  Icons.favorite,
                  color: Colors.red,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
