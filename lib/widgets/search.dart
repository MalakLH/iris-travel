import 'package:flutter/material.dart';

class ActivityCard extends StatelessWidget {
  final String imagePath;
  final String category;
  final String title;
  final String duration;
  final double rating;
  final String price;

  const ActivityCard({
    super.key,
    required this.imagePath,
    required this.category,
    required this.title,
    required this.duration,
    required this.rating,
    required this.price,
  });

  static const _cornerRadius = 14.0;
  static const _starColor = Color(0xFF9B0D2A);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_cornerRadius),
        border: Border.all(color: Colors.blueGrey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImage(),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  duration,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
                const SizedBox(height: 8),
                _buildRating(),
                const SizedBox(height: 10),
                Text(
                  '$price per person',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    // Détection automatique : commence par http -> Network, sinon -> Asset
    final bool isNetwork = imagePath.startsWith('http');

    return ClipRRect(
      borderRadius:
          const BorderRadius.vertical(top: Radius.circular(_cornerRadius)),
      child: SizedBox(
        height: 130,
        width: double.infinity,
        child: isNetwork
            ? Image.network(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey[200],
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                ),
              )
            : Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey[200],
                  child:
                      const Icon(Icons.image_not_supported, color: Colors.grey),
                ),
              ),
      ),
    );
  }

  Widget _buildRating() {
    return Row(
      children: List.generate(5, (index) {
        return Padding(
          padding: const EdgeInsets.only(right: 2),
          child: Icon(
            index < rating.floor() ? Icons.star : Icons.star_border,
            size: 16,
            color: index < rating.floor() ? _starColor : Colors.grey.shade300,
          ),
        );
      }),
    );
  }
}
