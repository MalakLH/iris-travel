import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widgets/destination.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFF),
      bottomNavigationBar: _buildBottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _buildHeader(),
              const SizedBox(height: 12),
              _buildBanner(),
              const SizedBox(height: 16),
              _buildLocationPrompt(),
              const SizedBox(height: 24),

              _buildSectionTitle('Recently viewed'),
              const SizedBox(height: 12),

              // Affichage dynamique depuis Firestore avec gestion d'erreurs
              user == null
                  ? const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text("Veuillez vous connecter"),
                    )
                  : _buildRecentTripsSection(user.uid),

              const SizedBox(height: 24),
              _buildSectionTitle('Based on your search in Rome'),
              const SizedBox(height: 12),
              _buildStaticActivities(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // --- RÉCUPÉRATION DES DONNÉES FIRESTORE ---
  Widget _buildRecentTripsSection(String uid) {
    return StreamBuilder<QuerySnapshot>(
      // Rappel : Nécessite un INDEX COMPOSITE (clique sur le lien dans ta console de debug)
      stream: FirebaseFirestore.instance
          .collection('trips')
          .where('collaborators', arrayContains: uid)
          .orderBy('startDate', descending: true)
          .limit(5)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          debugPrint("ERREUR FIRESTORE : ${snapshot.error}");
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Erreur : Vérifiez l'index Firestore dans votre console.",
              style: TextStyle(color: Colors.red[700], fontSize: 13),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
              height: 150,
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)));
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text("Aucun voyage récent trouvé.",
                style: TextStyle(color: Colors.grey)),
          );
        }

        return SizedBox(
          height: 220,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: snapshot.data!.docs.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              var data =
                  snapshot.data!.docs[index].data() as Map<String, dynamic>;

              // Sécurité Image : on utilise une image par défaut si l'URL est nulle ou morte
              String imgUrl = data['cityImage'] ?? data['image'] ?? '';

              return DestinationCard(
                imageUrl: imgUrl.isNotEmpty ? imgUrl : 'assets/images/rome.jpg',
                city: data['cityName'] ?? data['city'] ?? 'Ville inconnue',
                country: data['country'] ?? 'Trip',
              );
            },
          ),
        );
      },
    );
  }

  // --- WIDGETS DE STRUCTURE ---

  Widget _buildHeader() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        'Home',
        style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF9AA6B2)),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A2E46)),
      ),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              'https://picsum.photos/seed/travel/800/400',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 180,
                color: Colors.blueGrey[100],
                child: const Icon(Icons.landscape, size: 50),
              ),
            ),
          ),
          Positioned(
            bottom: 15,
            left: 15,
            right: 15,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.grey, size: 20),
                  SizedBox(width: 10),
                  Text("Where to?", style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationPrompt() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)
          ],
        ),
        child: const Row(
          children: [
            Icon(Icons.location_on, color: Colors.blue),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Epic Experiences nearby',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Allow location access',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.blue),
          ],
        ),
      ),
    );
  }

  Widget _buildStaticActivities() {
    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          _activityPlaceholder(
              'assets/images/park.jpg', 'Villa Borghese Gardens'),
          const SizedBox(width: 16),
          _activityPlaceholder('assets/images/rome.jpg', 'Colosseum Tour'),
        ],
      ),
    );
  }

  Widget _activityPlaceholder(String img, String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            img,
            height: 150,
            width: 200,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
                height: 150,
                width: 200,
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported)),
          ),
        ),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        if (index == _currentIndex)
          return; // Évite de recharger la page actuelle

        setState(() => _currentIndex = index);

        // Navigation
        if (index == 2) Navigator.pushNamed(context, '/trips');
        if (index == 4) Navigator.pushNamed(context, '/account');
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Trips'),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Friends'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
      ],
    );
  }
}
