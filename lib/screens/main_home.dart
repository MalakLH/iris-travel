import 'package:flutter/material.dart';
import '../widgets/destination.dart';
import '../widgets/search.dart';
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
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Home',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9AA6B2),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _buildBanner(),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildLocationPrompt(),
            ),
            const SizedBox(height: 24),
            
            // --- SECTION 1: Recently Viewed (Static) ---
            _buildSectionTitle('Recently viewed'),
            const SizedBox(height: 12),
            _buildDestinationList([
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/rome'),
                child: const DestinationCard(
                  imageUrl: 'assets/images/rome.jpg',
                  city: 'Rome',
                  country: 'Italy',
                ),
              ),
            ]),

            const SizedBox(height: 24),
            
            // --- SECTION 2: Monuments & Experiences (Dynamic from Firebase) ---
            _buildSectionTitle('Based on your search in Rome'),
            const SizedBox(height: 12),
            FutureBuilder<List<Activity>>(
              future: destinationService.getActivities(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox(
                    height: 290,
                    child: Center(child: CircularProgressIndicator()),
                  );
                } 
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } 
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No monuments found in Firestore'));
                }

                final activities = snapshot.data!;
                return _buildActivityList(
                  activities.map((act) => GestureDetector(
                    onTap: () {
                      // FIXED: Route name changed from '/monument_details' to '/monument'
                      // This matches what we wrote in AppRouter
                      Navigator.pushNamed(
                        context, 
                        '/monument', 
                        arguments: act, // This passes the whole Activity object
                      );
                    },
                    child: ActivityCard(
                      imagePath: act.imagePath,
                      category: act.category,
                      title: act.title,
                      duration: act.duration,
                      rating: act.rating,
                      price: act.price,
                      isAssetImage: false, 
                    ),
                  )).toList(),
                );
              },
            ),

            const SizedBox(height: 24),
            
            // --- SECTION 3: More Destinations (Dynamic from Firebase) ---
            _buildSectionTitle('More destinations around the world'),
            const SizedBox(height: 12),
            FutureBuilder<List<Destination>>(
              future: destinationService.getDestinations(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox(
                    height: 220,
                    child: Center(child: CircularProgressIndicator()),
                  );
                } 
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } 
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No destinations found'));
                }

                final destinations = snapshot.data!;
                return _buildDestinationList(
                  destinations.map((dest) => GestureDetector(
                    onTap: () {
                      // Note: Ensure '/destination_details' is added to your AppRouter switch case
                      Navigator.pushNamed(context, '/destination_details', arguments: dest);
                    },
                    child: DestinationCard(
                      imageUrl: dest.imageUrl, 
                      city: dest.name,
                      country: dest.country,
                    ),
                  )).toList(),
                );
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // --- UI HELPER METHODS (Keep these as they are) ---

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

  Widget _buildDestinationList(List<Widget> items) {
    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: items.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) => items[index],
      ),
    );
  }

  Widget _buildActivityList(List<Widget> items) {
    return SizedBox(
      height: 290,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: items.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) => SizedBox(width: 230, child: items[index]),
      ),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://images.unsplash.com/photo-1503220317375-aaad61436b1b?auto=format&fit=crop&w=800&q=80',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            left: 15,
            right: 15,
            bottom: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 12),
                  Text('Search destinations...', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationPrompt() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(Icons.location_on, color: Colors.blue),
          SizedBox(width: 12),
          Expanded(child: Text('Epic Experiences nearby', style: TextStyle(fontWeight: FontWeight.bold))),
          Icon(Icons.arrow_forward_ios, size: 14, color: Colors.blue),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: 0,
      selectedItemColor: Colors.blue,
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
    );
  }
}