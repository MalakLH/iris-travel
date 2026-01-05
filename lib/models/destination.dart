class Destination {
  final String id;
  final String name;
  final String country;
  final String description;
  final String imageUrl;

  Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.description,
    required this.imageUrl,
  });

  factory Destination.fromFirestore(Map<String, dynamic> data, String id) {
    return Destination(
      id: id,
      name: data['name'],
      country: data['country'],
      description: data['description'],
      imageUrl: data['imageUrl'],
    );
  }
}
