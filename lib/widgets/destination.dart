import 'package:flutter/material.dart';

class DestinationCard extends StatelessWidget {
	final String imageUrl;
	final String city;
	final String country;

	const DestinationCard({
		Key? key,
		required this.imageUrl,
		required this.city,
		required this.country,
	}) : super(key: key);

	@override
	Widget build(BuildContext context) {
		return SizedBox(
			width: 160,
			child: Column(
				crossAxisAlignment: CrossAxisAlignment.start,
				mainAxisSize: MainAxisSize.min,
				children: [
					ClipRRect(
						borderRadius: BorderRadius.circular(16),
						child: Image.network(
							imageUrl,
							height: 160,
							width: 160,
							fit: BoxFit.cover,
							errorBuilder: (context, error, stackTrace) {
								return Container(
									height: 160,
									width: 160,
									color: Colors.grey[300],
									child: const Icon(Icons.image, size: 50, color: Colors.grey),
								);
							},
						),
					),
					const SizedBox(height: 8),
					Text(
						city,
						style: const TextStyle(
							fontSize: 16,
							fontWeight: FontWeight.bold,
							color: Colors.black87,
						),
						maxLines: 1,
						overflow: TextOverflow.ellipsis,
					),
					Text(
						country,
						style: TextStyle(
							fontSize: 14,
							color: Colors.black.withOpacity(0.6),
						),
						maxLines: 1,
						overflow: TextOverflow.ellipsis,
					),
				],
			),
		);
	}
}
