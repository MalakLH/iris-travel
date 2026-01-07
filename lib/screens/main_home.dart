import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Added for Firestore
import 'package:firebase_auth/firebase_auth.dart';    // Added to get current UID
import '../services/destination_service.dart'; 
import '../models/destination.dart';            
import '../models/activity.dart';

class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DestinationService destinationService = DestinationService();
    
    // Get the current user's UID (Handling null with a fallback or empty string)
    final String uid = FirebaseAuth.instance.currentUser?.uid ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFF),
      bottomNavigationBar: _buildBottomNav(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. HERO SECTION
            _buildHeroHeader(),

            const SizedBox(height: 16),
            
            // 2. LOCATION PROMPT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildLocationPrompt(),
            ),

            const SizedBox(height: 24),
            
            // 3. DYNAMIC RECENT TRIPS (Replaced static section)
            _buildSectionTitle('Your Recent Trips'),
            const SizedBox(height: 12),
            _buildRecentTripsSection(uid),

            const SizedBox(height: 24),
            
            // 4. DYNAMIC ACTIVITY SECTIONS
            _buildSectionTitle('Based on your search in Rome'),
            const SizedBox(height: 12),
            _buildDynamicActivityRow(destinationService.getActivities()),

            const SizedBox(height: 24),

            _buildSectionTitle('Explore more in Italy'),
            const SizedBox(height: 12),
            _buildDynamicActivityRow(destinationService.getActivities()),

            const SizedBox(height: 24),

            _buildSectionTitle('Unforgettable experiences around the world'),
            const SizedBox(height: 12),
            _buildDynamicActivityRow(destinationService.getActivities()),

            const SizedBox(height: 24),
            
            // 5. MORE DESTINATIONS
            _buildSectionTitle('More destinations around the world'),
            const SizedBox(height: 12),
            _buildDynamicDestinationRow(context, destinationService.getDestinations()),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- DYNAMIC FIRESTORE SECTION ---

  Widget _buildRecentTripsSection(String uid) {
    if (uid.isEmpty) return const _MessagePlaceholder(text: "Please log in to see trips.");

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('trips')
          .where('collaborators', arrayContains: uid)
          .orderBy('startDate', descending: true)
          .limit(5)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          debugPrint("Firestore Error: ${snapshot.error}");
          return const _MessagePlaceholder(text: "Connection error or missing index");
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(height: 200, child: Center(child: CircularProgressIndicator()));
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const _MessagePlaceholder(text: "No recent trips found.");
        }

        return SizedBox(
          height: 220,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: snapshot.data!.docs.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              var data = snapshot.data!.docs[index].data() as Map<String, dynamic>;

              final String cityName = data['cityName'] ?? data['city'] ?? 'New Destination';
              final String countryName = data['country'] ?? 'Trip';
              final String? rawImage = data['cityImage'] ?? data['imageUrl'] ?? data['image'];
              
              final String imageUrl = (rawImage != null && rawImage.isNotEmpty)
                  ? rawImage
                  : 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=500';

              return GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/trips'),
                child: DestinationCard(
                  imageUrl: imageUrl,
                  city: cityName,
                  country: countryName,
                ),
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
              image: NetworkImage('https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80'),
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
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1A2E46),
        ),
      ),
    );
  }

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

  Widget _buildDynamicDestinationRow(BuildContext context, Future<List<Destination>> future) {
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
              return GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/rome'),
                child: Column(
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
                ),
              );
            },
          ),
        );
      },
    );
  }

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
    );
  }
}

// --- SUPPORTING WIDGETS ---

class DestinationCard extends StatelessWidget {
  final String imageUrl;
  final String city;
  final String country;

  const DestinationCard({
    super.key,
    required this.imageUrl,
    required this.city,
    required this.country,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            imageUrl,
            height: 160,
            width: 180,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 160,
              width: 180,
              color: Colors.grey[300],
              child: const Icon(Icons.image_not_supported),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(city, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(country, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }
}

class _MessagePlaceholder extends StatelessWidget {
  final String text;
  const _MessagePlaceholder({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Text(text, style: const TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
    );
  }
}

// (Keeping your existing _FigmaActivityCard here...)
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