import 'package:flutter/material.dart';

class ActivityCard extends StatelessWidget {
  final String imagePath; // Changed from imageUrl to imagePath
  final String category;
  final String title;
  final String duration;
  final double rating;
  final String price;
  final bool isAssetImage; // Flag to determine if it's an asset or network image

  const ActivityCard({
    super.key,
    required this.imagePath,
    required this.category,
    required this.title,
    required this.duration,
    required this.rating,
    required this.price,
    this.isAssetImage = true, // Default to asset images
  });

  static const _cardWidth = 230.0;
  static const _cornerRadius = 14.0;
  static const _starColor = Color(0xFF9B0D2A);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _cardWidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_cornerRadius),
        border: Border.all(color: Colors.blueGrey.shade100),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(12, 0, 0, 0),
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
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  duration,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                _buildRating(),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '$price ',
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                      TextSpan(
                        text: 'per person',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(_cornerRadius)),
      child: Stack(
        children: [
          SizedBox(
            height: 130,
            width: double.infinity,
            child: isAssetImage
                ? Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                  )
                : Image.network(
                    imagePath,
                    fit: BoxFit.cover,
                  ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: Material(
              color: Colors.white,
              shape: const CircleBorder(),
              elevation: 2,
              child: IconButton(
                icon: const Icon(Icons.favorite_border),
                color: Colors.black87,
                onPressed: () {},
                constraints: const BoxConstraints.tightFor(width: 34, height: 34),
                padding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRating() {
    final filledStars = rating.floor();
    return Row(
      children: List.generate(5, (index) {
        final isFilled = index < filledStars;
        return Padding(
          padding: const EdgeInsets.only(right: 2),
          child: Icon(
            isFilled ? Icons.star : Icons.star_border,
            size: 16,
            color: isFilled ? _starColor : Colors.grey.shade300,
          ),
        );
      }),
    );
  }
}