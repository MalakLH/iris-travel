import 'package:flutter/material.dart';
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
            // 1. HERO SECTION
            _buildHeroHeader(),

            const SizedBox(height: 16),
            
            // 2. LOCATION PROMPT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildLocationPrompt(),
            ),

            const SizedBox(height: 24),
            
            // 3. RECENTLY VIEWED (Navigates to /rome)
            _buildSectionTitle('Recently viewed'),
            const SizedBox(height: 12),
            _buildDestinationList([
              _buildLargeDestinationCard(
                context, 
                'assets/images/rome.jpg', 
                'Rome', 
                'Italy', 
                '/rome', 
              ),
            ]),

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
            
            // 5. MORE DESTINATIONS (Now also navigates to /rome)
            _buildSectionTitle('More destinations around the world'),
            const SizedBox(height: 12),
            _buildDynamicDestinationRow(context, destinationService.getDestinations()),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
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

  Widget _buildLargeDestinationCard(BuildContext context, String img, String city, String country, String routeName) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, routeName),
      child: Column(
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
      ),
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

  // UPDATED: Added context and GestureDetector to navigate to /rome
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
                onTap: () => Navigator.pushNamed(context, '/rome'), // Navigate to Rome page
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

  Widget _buildDestinationList(List<Widget> items) {
    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: items,
      ),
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