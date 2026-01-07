import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widgets/destination.dart';
<<<<<<< HEAD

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
=======
import '../services/destination_service.dart'; 
import '../models/destination.dart';           
import '../models/activity.dart';

class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DestinationService destinationService = DestinationService();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFF),
      bottomNavigationBar: _buildBottomNav(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. FIGMA HERO SECTION (Image + Integrated Search)
            _buildHeroHeader(),

            const SizedBox(height: 16),
            
            // 2. LOCATION PROMPT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildLocationPrompt(),
            ),

            const SizedBox(height: 24),
            
            // 3. RECENTLY VIEWED
            _buildSectionTitle('Recently viewed'),
            const SizedBox(height: 12),
            _buildDestinationList([
              _buildLargeDestinationCard(
                'assets/images/rome.jpg', 
                'Rome', 
                'Italy', 
              ),
            ]),

            const SizedBox(height: 24),
            
            // 4. BASED ON SEARCH IN ROME (Dynamic)
            _buildSectionTitle('Based on your search in Rome'),
            const SizedBox(height: 12),
            _buildDynamicActivityRow(destinationService.getActivities()),

            const SizedBox(height: 24),

            // 5. EXPLORE MORE IN ITALY
            _buildSectionTitle('Explore more in Italy'),
            const SizedBox(height: 12),
            _buildDynamicActivityRow(destinationService.getActivities()),

            const SizedBox(height: 24),

            // 6. UNFORGETTABLE EXPERIENCES
            _buildSectionTitle('Unforgettable experiences around the world'),
            const SizedBox(height: 12),
            _buildDynamicActivityRow(destinationService.getActivities()),

            const SizedBox(height: 24),
            
            // 7. MORE DESTINATIONS
            _buildSectionTitle('More destinations around the world'),
            const SizedBox(height: 12),
            _buildDynamicDestinationRow(destinationService.getDestinations()),
            
            const SizedBox(height: 40),
          ],
>>>>>>> 0e6fe523a760f5ba9c7b7937f7dcb38b39099568
        ),
      ),
    );
  }

<<<<<<< HEAD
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
=======
  // --- UI COMPONENTS ---

  Widget _buildHeroHeader() {
    return Stack(
      children: [
        Container(
          height: 260,
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage('https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        // Search Bar matching Figma
        Positioned(
          bottom: 40,
          left: 20,
          right: 20,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.black12),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Places to go, things to do, hotels...',
                hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                prefixIcon: Icon(Icons.search, color: Colors.black54),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLocationPrompt() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
          ),
          child: const Icon(Icons.location_on_outlined, color: Colors.black87, size: 24),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Epic Experiences nearby', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text('Allow location access', style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ),
        const Icon(Icons.arrow_forward, color: Colors.black54),
      ],
>>>>>>> 0e6fe523a760f5ba9c7b7937f7dcb38b39099568
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: const TextStyle(
<<<<<<< HEAD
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
=======
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1A2E46),
        ),
      ),
    );
  }

  Widget _buildLargeDestinationCard(String img, String city, String country) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            'https://images.unsplash.com/photo-1552832230-c0197dd311b5?auto=format&fit=crop&w=400&q=80',
            height: 160,
            width: 180,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 8),
        Text(city, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(country, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }

  // --- DYNAMIC DATA BUILDERS ---

  Widget _buildDynamicActivityRow(Future<List<Activity>> future) {
    return FutureBuilder<List<Activity>>(
      future: future,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox(height: 100, child: Center(child: CircularProgressIndicator()));
        return SizedBox(
          height: 300,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: snapshot.data!.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) => _FigmaActivityCard(activity: snapshot.data![index]),
          ),
        );
      },
    );
  }

  Widget _buildDynamicDestinationRow(Future<List<Destination>> future) {
    return FutureBuilder<List<Destination>>(
      future: future,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox(height: 100, child: Center(child: CircularProgressIndicator()));
        return SizedBox(
          height: 220,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: snapshot.data!.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final dest = snapshot.data![index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(dest.imageUrl, height: 140, width: 160, fit: BoxFit.cover),
                  ),
                  const SizedBox(height: 8),
                  Text(dest.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(dest.country, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildDestinationList(List<Widget> items) {
>>>>>>> 0e6fe523a760f5ba9c7b7937f7dcb38b39099568
    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
<<<<<<< HEAD
        children: [
          _activityPlaceholder(
              'assets/images/park.jpg', 'Villa Borghese Gardens'),
          const SizedBox(width: 16),
          _activityPlaceholder('assets/images/rome.jpg', 'Colosseum Tour'),
        ],
=======
        children: items,
>>>>>>> 0e6fe523a760f5ba9c7b7937f7dcb38b39099568
      ),
    );
  }

<<<<<<< HEAD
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
=======
  Widget _buildBottomNav(BuildContext context) {
    return Container(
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
      child: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue[700],
        unselectedItemColor: Colors.blueGrey[300],
        backgroundColor: Colors.transparent,
        elevation: 0,
        onTap: (index) {
          final routes = ['/home', '/search', '/trips', '/friends', '/account'];
          Navigator.pushNamed(context, routes[index]);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Trips'),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Friends'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Account'),
        ],
      ),
>>>>>>> 0e6fe523a760f5ba9c7b7937f7dcb38b39099568
    );
  }
}

// --- CUSTOM ACTIVITY CARD WIDGET ---

class _FigmaActivityCard extends StatelessWidget {
  final Activity activity;
  const _FigmaActivityCard({required this.activity});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/monument', arguments: activity),
      child: Container(
        width: 220,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black.withOpacity(0.08)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(activity.imagePath, height: 130, width: double.infinity, fit: BoxFit.cover),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.favorite_border, size: 18, color: Colors.black87),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(activity.category, style: const TextStyle(color: Colors.blue, fontSize: 11, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(activity.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(activity.duration, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      ...List.generate(4, (_) => const Icon(Icons.star, color: Color(0xFF8B0021), size: 16)),
                      const SizedBox(width: 4),
                      Text(activity.rating.toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(text: activity.price, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14)),
                        const TextSpan(text: ' per person', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}