class Review {
  final String name, date, comment;
  final int rating;

  Review({required this.name, required this.date, required this.comment, required this.rating});

  factory Review.fromMap(Map<String, dynamic> data) {
    return Review(
      name: data['name'] ?? 'Guest',
      date: data['date'] ?? 'Recent',
      comment: data['comment'] ?? '',
      rating: (data['rating'] ?? 5).toInt(),
    );
  }
}

class Activity {
  final String id, title, category, imagePath, duration, price, description;
  final double rating;
  final List<String> highlights;
  final List<String> whatsIncluded;
  final List<Review> reviews;
  final List<String> tags;
  final String location;  
  final int maxParticipants;

  Activity({
    required this.id, required this.title, required this.category,
    required this.imagePath, required this.duration, required this.price,
    required this.rating, required this.description,
    required this.highlights, required this.whatsIncluded, required this.reviews,
    required this.tags, required this.location,
    required this.maxParticipants, 
  });

  factory Activity.fromFirestore(Map<String, dynamic> data, String id) {
    return Activity(
      id: id,
      title: data['title'] ?? 'Monument',
      category: data['category'] ?? 'Sightseeing',
      imagePath: data['imagePath'] ?? '',
      duration: data['duration'] ?? 'Flexible',
      // FIXED: Added backslash to escape the dollar sign
      price: data['price'] ?? '0\$', 
      description: data['description'] ?? 'No description provided.',
      rating: (data['rating'] ?? 0.0).toDouble(),
      highlights: List<String>.from(data['highlights'] ?? []),
      tags: List<String>.from(data['tags'] ?? []),
      whatsIncluded: List<String>.from(data['whatsIncluded'] ?? []),
      maxParticipants: data['maxParticipants'] ?? '1',
      location: data['location'] ?? '',
      reviews: (data['reviews'] as List? ?? [])
          .map((r) => Review.fromMap(r as Map<String, dynamic>))
          .toList(),
    );
  }
}