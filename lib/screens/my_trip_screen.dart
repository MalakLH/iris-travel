import 'package:flutter/material.dart';

class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key});

  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen> {
  // Définition de votre couleur Bordeaux
  static const Color burgundyColor = Color.fromARGB(255, 124, 3, 3);

  // 0 = Upcoming, 1 = Completed
  int _selectedTab = 0;

  // Vos données de voyages enrichies (Images remplacées par NetworkImage pour l'aperçu)
  final List<Map<String, dynamic>> allTrips = [
    {
      'city': 'Tokyo',
      'country': 'Japan',
      'image': 'assets/images/Tokoyo.jpg',
      'startDate': '15 Oct 2025',
      'endDate': '22 Oct 2025',
      'duration': '7 Days',
      'travelers': '2 Travelers',
      'status': 'upcoming',
    },
    {
      'city': 'Istanbul',
      'country': 'Turkey',
      'image': 'assets/images/Istanbul.jpg',
      'startDate': '05 Nov 2025',
      'endDate': '10 Nov 2025',
      'duration': '5 Days',
      'travelers': '1 Traveler',
      'status': 'upcoming',
    },
    {
      'city': 'Rome',
      'country': 'Italy',
      'image': 'assets/images/Rome.jpg',
      'startDate': '12 Dec 2025',
      'endDate': '18 Dec 2025',
      'duration': '6 Days',
      'travelers': '3 Travelers',
      'status': 'upcoming',
    },
    {
      'city': 'Barcelona',
      'country': 'Spain',
      'image': 'assets/images/Barcelon.jpg',
      'startDate': '10 Jan 2024',
      'endDate': '15 Jan 2024',
      'duration': '5 Days',
      'travelers': '4 Travelers',
      'status': 'completed',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Filtrer les voyages selon l'onglet sélectionné
    final filteredTrips = allTrips.where((trip) {
      if (_selectedTab == 0) {
        return trip['status'] == 'upcoming';
      } else {
        return trip['status'] == 'completed';
      }
    }).toList();

    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromRGBO(233, 240, 248, 1.0),
              Color.fromRGBO(249, 252, 255, 1.0),
              Color.fromRGBO(233, 240, 248, 1.0),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // --- EN-TÊTE AVEC BOUTON RETOUR ---
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20.0, vertical: 20.0),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(128),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          "My Trips",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(221, 20, 51, 110),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 45), // Pour l'équilibre visuel
                  ],
                ),
              ),

              // --- ONGLETS UPCOMING / COMPLETED ---
              Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: burgundyColor.withAlpha(38),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    _buildTabButton("Upcoming", 0),
                    _buildTabButton("Completed", 1),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // --- LISTE DES VOYAGES ---
              Expanded(
                child: ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  itemCount: filteredTrips.length,
                  itemBuilder: (context, index) {
                    return _buildDetailedTripCard(filteredTrips[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // --- FOOTER ---
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromRGBO(233, 240, 248, 1.0),
              Color.fromRGBO(249, 252, 255, 1.0),
              Color.fromRGBO(233, 240, 248, 1.0),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Color.fromARGB(255, 195, 195, 195),
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          currentIndex: 2,
          selectedItemColor: const Color.fromARGB(255, 43, 141,
              187), // Modification : item sélectionné en bordeaux aussi
          unselectedItemColor: Colors.grey,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          elevation: 0,
          onTap: (index) {
                  switch (index) {
                    case 0:
                      Navigator.pushNamed(context, '/home');
                      break;
                    case 1:
                      Navigator.pushNamed(context, '/search');
                      break;
                    case 2:
                      Navigator.pushNamed(context, '/trips');
                      break;
                    case 3:
                      Navigator.pushNamed(context, '/friends');
                      break;
                    case 4:
                      Navigator.pushNamed(context, '/account');
                      break;
                      }
                    },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag),
              label: 'Trips',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              label: 'Friends',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour les boutons des onglets
  Widget _buildTabButton(String title, int index) {
    bool isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            // Modification : Bordeaux au lieu de noir (Colors.black87)
            color: isSelected ? burgundyColor : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget Carte de Voyage Détaillée
  Widget _buildDetailedTripCard(Map<String, dynamic> trip) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Partie Image
          Container(
            height: 150,
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
              image: DecorationImage(
                image: NetworkImage(
                    trip['image']), // Utilisation de NetworkImage pour l'aperçu
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                // Overlay sombre pour le titre
                Container(
                  decoration: BoxDecoration(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(20)),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withAlpha(179),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                // Titre Ville et Pays sur l'image
                Positioned(
                  bottom: 15,
                  left: 15,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        trip['city'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.location_on,
                              color: Colors.white70, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            trip['country'],
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Partie Détails (Start Date, End Date, Duration, Travelers)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDetailItem(
                    Icons.calendar_today, "Start Date", trip['startDate']),
                _buildDetailItem(Icons.event, "End Date", trip['endDate']),
                _buildDetailItem(
                    Icons.timer_outlined, "Duration", trip['duration']),
                _buildDetailItem(
                    Icons.group_outlined, "Travelers", trip['travelers']),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: Colors.grey),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
