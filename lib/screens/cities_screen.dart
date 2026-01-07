import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Importation indispensable
import '../widgets/city_chip.dart';
import 'city_detail_screen.dart';

class CitiesScreen extends StatelessWidget {
  // Ces variables permettent de récupérer les dates choisies sur l'écran précédent
  final DateTime startDate;
  final DateTime endDate;

  const CitiesScreen({
    super.key,
    required this.startDate,
    required this.endDate,
  });

  // Cette fonction s'occupe de l'enregistrement et de la navigation
  Future<void> _saveTripAndNavigate(
      BuildContext context, Map<String, dynamic> cityData) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("Veuillez vous connecter pour planifier un voyage.")),
      );
      return;
    }

    try {
      // Enregistrement dans Firestore avec les noms de champs standardisés
      await FirebaseFirestore.instance.collection('trips').add({
        'cityName': cityData['name'], // Pour MyTripsScreen
        'cityImage': cityData['image'], // Pour MyTripsScreen
        'country': cityData['country'] ?? 'Unknown',
        'startDate': Timestamp.fromDate(startDate), // Format Date Firebase
        'endDate': Timestamp.fromDate(endDate), // Format Date Firebase
        'collaborators': [user.uid], // Pour que le filtre MyTrips fonctionne
        'travelers': 1, // Valeur par défaut
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Navigation vers l'écran de détail après l'enregistrement
      if (context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CityDetailScreen(cityData: cityData),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erreur lors de l'enregistrement : $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE9F0F8), Color(0xFFF9FCFF)],
          ),
        ),
        child: SafeArea(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('cities').snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(child: Text("Aucune ville disponible."));
              }

              final cityDocs = snapshot.data!.docs;

              return SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                child: Column(
                  children: [
                    // Barre de navigation supérieure
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back_ios,
                              size: 16, color: Colors.blueAccent),
                          label: const Text(
                            "Retour",
                            style: TextStyle(
                                color: Colors.blueAccent,
                                fontWeight: FontWeight.w600,
                                fontSize: 16),
                          ),
                        ),
                        TextButton(
                          onPressed: () =>
                              Navigator.pushReplacementNamed(context, '/home'),
                          child: const Text(
                            "Skip",
                            style: TextStyle(
                                color: Colors.blueAccent,
                                fontWeight: FontWeight.w600,
                                fontSize: 16),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),
                    // Image.asset('assets/images/logo.png', height: 100), // Assure-toi que le logo existe
                    const Icon(Icons.travel_explore,
                        size: 80, color: Colors.blueAccent),
                    const SizedBox(height: 20),
                    const Text(
                      "Let's go places",
                      style:
                          TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 30),

                    Wrap(
                      spacing: 12,
                      runSpacing: 16,
                      alignment: WrapAlignment.center,
                      children: cityDocs.map((doc) {
                        final data = doc.data() as Map<String, dynamic>;
                        return CityChip(
                          label: data['name'] ?? '',
                          onTap: () => _saveTripAndNavigate(context, data),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
