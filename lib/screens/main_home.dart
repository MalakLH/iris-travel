import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widgets/destination.dart';
import '../services/destination_service.dart';
import '../models/destination.dart';
import '../models/activity.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;
  final DestinationService destinationService = DestinationService();

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFF),
      bottomNavigationBar: _buildBottomNav(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. HERO SECTION (Image + Search)
            _buildHeroHeader(),

            const SizedBox(height: 16),

            // 2. LOCATION PROMPT
            _buildLocationPrompt(),

            const SizedBox(height: 24),

            // 3. RECENTLY VIEWED (Dynamique depuis Firestore)
            _buildSectionTitle('Recently viewed'),
            const SizedBox(height: 12),
            user == null
                ? const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text("Please log in to see recent trips"),
                  )
                : _buildRecentTripsSection(user.uid),

            const SizedBox(height: 24),

            // 4. BASED ON SEARCH (Dynamique depuis Service)
            _buildSectionTitle('Based on your search in Rome'),
            const SizedBox(height: 12),
            _buildDynamicActivityRow(destinationService.getActivities()),

            const SizedBox(height: 24),

            // 5. EXPLORE MORE
            _buildSectionTitle('Explore more in Italy'),
            const SizedBox(height: 12),
            _buildDynamicActivityRow(destinationService.getActivities()),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- LOGIQUE FIRESTORE ---
  Widget _buildRecentTripsSection(String uid) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('trips')
          .where('collaborators', arrayContains: uid)
          .orderBy('startDate', descending: true)
          .limit(5)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) return Text("Error: Check Firestore Index");
        if (snapshot.connectionState == ConnectionState.waiting)
          return const Center(child: CircularProgressIndicator());
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty)
          return const Text("No recent trips.");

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
              return DestinationCard(
                imageUrl: data['cityImage'] ?? 'https://picsum.photos/200',
                city: data['cityName'] ?? 'Unknown',
                country: data['country'] ?? 'Trip',
              );
            },
          ),
        );
      },
    );
  }

  // --- UI COMPONENTS ---
  Widget _buildHeroHeader() {
    return Stack(
      children: [
        Container(
          height: 260,
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(
                  'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: 40,
          left: 20,
          right: 20,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Places to go, things to do...',
                prefixIcon: Icon(Icons.search),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLocationPrompt() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          const Icon(Icons.location_on_outlined, color: Colors.blue),
          const SizedBox(width: 12),
          const Expanded(
              child: Text('Epic Experiences nearby',
                  style: TextStyle(fontWeight: FontWeight.bold))),
          const Icon(Icons.arrow_forward, size: 16),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(title,
          style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A2E46))),
    );
  }

  Widget _buildDynamicActivityRow(Future<List<Activity>> future) {
    return FutureBuilder<List<Activity>>(
      future: future,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const CircularProgressIndicator();
        return SizedBox(
          height: 280,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: snapshot.data!.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) =>
                _FigmaActivityCard(activity: snapshot.data![index]),
          ),
        );
      },
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() => _currentIndex = index);
        final routes = ['/home', '/search', '/trips', '/friends', '/account'];
        if (index != 0) Navigator.pushNamed(context, routes[index]);
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue[700],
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

class _FigmaActivityCard extends StatelessWidget {
  final Activity activity;
  const _FigmaActivityCard({required this.activity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(activity.imagePath,
                height: 120, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(activity.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 1),
                Text(activity.price,
                    style: const TextStyle(
                        color: Colors.blue, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
