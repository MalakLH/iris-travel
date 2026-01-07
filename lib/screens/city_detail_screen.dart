import 'package:flutter/material.dart';
import '../widgets/search.dart';

class CityDetailScreen extends StatelessWidget {
  final Map<String, dynamic> cityData;

  const CityDetailScreen({super.key, required this.cityData});

  // On définit la couleur bordeaux pour rester cohérent avec le reste de l'app
  static const Color burgundyColor = Color.fromARGB(255, 124, 3, 3);

  @override
  Widget build(BuildContext context) {
    // Récupération sécurisée des activités
    final Map<String, dynamic> activitiesMap = cityData['activities'] is Map
        ? cityData['activities'] as Map<String, dynamic>
        : {};

    return Scaffold(
      backgroundColor: const Color.fromRGBO(249, 252, 255, 1.0),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHero(context),
            _buildDescription(),
            // On boucle sur chaque catégorie (Hôtels, Culture, etc.)
            ...activitiesMap.entries.map((entry) {
              return _buildHorizontalSection(entry.key, entry.value as List);
            }).toList(),
            const SizedBox(
                height:
                    100), // Espace supplémentaire pour ne pas cacher le contenu par le bouton
          ],
        ),
      ),
      // --- AJOUT DU BOUTON EN BAS ---
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            // Navigation vers l'écran My Trips
            Navigator.pushNamed(context, '/trips');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: burgundyColor,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50), // Bouton large
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 2,
          ),
          child: const Text(
            "Continue to My Trips",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 300,
          width: double.infinity,
          child: Image.network(
            cityData['image'] ?? '',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                Container(color: Colors.grey),
          ),
        ),
        Positioned(
          top: 40,
          left: 16,
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(cityData['name'] ?? '',
              style:
                  const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(
            cityData['description'] ?? 'Aucune description disponible.',
            style: TextStyle(color: Colors.grey.shade800, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalSection(String title, List<dynamic> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(title,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          height: 300,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 20),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final activity = items[index] as Map<String, dynamic>;
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: ActivityCard(
                  imagePath: activity['image'] ?? '',
                  category: activity['category'] ?? '',
                  title: activity['title'] ?? '',
                  duration: activity['duration'] ?? '',
                  rating: (activity['rating'] ?? 0.0).toDouble(),
                  price: activity['price'] ?? '',
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
