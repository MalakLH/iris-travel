import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key});
  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen> {
  static const Color burgundyColor = Color.fromARGB(255, 124, 3, 3);
  int _selectedTab = 0; // 0 = Upcoming, 1 = Completed

  // Function to parse Firestore dates
  DateTime? _parseFirebaseDate(dynamic dateField) {
    if (dateField == null) return null;
    if (dateField is Timestamp) return dateField.toDate();
    if (dateField is String) {
      try {
        return DateFormat('dd MMM yyyy').parse(dateField);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
    final DateTime now = DateTime.now();

    return Scaffold(
      // Floating Action Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, '/date');
        },
        backgroundColor: burgundyColor,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Add a Trip",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),

      // NEW FIXED FOOTER
      bottomNavigationBar: _buildBottomNav(context),

      body: Container(
        constraints: const BoxConstraints.expand(),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE9F0F8),
              Color(0xFFF9FCFF),
              Color(0xFFE9F0F8)
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20.0),
                child: Center(
                  child: Text("My Trips",
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF14336E))),
                ),
              ),

              // Tabs
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25)),
                child: Row(
                  children: [
                    _buildTabButton("Upcoming", 0),
                    _buildTabButton("Completed", 1),
                  ],
                ),
              ),

              // Trip List
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('trips')
                      .where('collaborators', arrayContains: currentUserId)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                          child: CircularProgressIndicator(color: burgundyColor));
                    }

                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return _buildEmptyState();
                    }

                    final filteredDocs = snapshot.data!.docs.where((doc) {
                      final data = doc.data() as Map<String, dynamic>;
                      DateTime? endDate = _parseFirebaseDate(data['endDate']);
                      if (endDate == null) return _selectedTab == 0;

                      if (_selectedTab == 0) {
                        return endDate.isAfter(now) ||
                            (endDate.day == now.day &&
                                endDate.month == now.month &&
                                endDate.year == now.year);
                      } else {
                        return endDate.isBefore(now);
                      }
                    }).toList();

                    if (filteredDocs.isEmpty) return _buildEmptyState();

                    return ListView.builder(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, top: 10, bottom: 100),
                      itemCount: filteredDocs.length,
                      itemBuilder: (context, index) {
                        final data =
                            filteredDocs[index].data() as Map<String, dynamic>;
                        return _buildTripCard(data);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- UI WIDGETS ---

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.map_outlined,
              size: 80, color: Colors.grey.withOpacity(0.5)),
          const SizedBox(height: 10),
          const Text("No trips found.",
              style: TextStyle(color: Colors.grey, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildTripCard(Map<String, dynamic> trip) {
    String name = trip['cityName'] ?? trip['city'] ?? 'Unknown City';
    String imageUrl = trip['cityImage'] ??
        trip['image'] ??
        'https://via.placeholder.com/400x150';

    String startStr = trip['startDate'] is Timestamp
        ? DateFormat('dd MMM yyyy').format(trip['startDate'].toDate())
        : (trip['startDate']?.toString() ?? '--');
    String endStr = trip['endDate'] is Timestamp
        ? DateFormat('dd MMM yyyy').format(trip['endDate'].toDate())
        : (trip['endDate']?.toString() ?? '--');

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
              image: DecorationImage(
                  image: NetworkImage(imageUrl), fit: BoxFit.cover),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.7),
                      Colors.transparent
                    ]),
              ),
              padding: const EdgeInsets.all(15),
              alignment: Alignment.bottomLeft,
              child: Text(name,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoColumn("Start", startStr),
                _buildInfoColumn("End", endStr),
                _buildInfoColumn(
                    "Travelers", trip['travelers']?.toString() ?? '1'),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildTabButton(String title, int index) {
    bool isSelected = _selectedTab == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
              color: isSelected ? burgundyColor : Colors.transparent,
              borderRadius: BorderRadius.circular(20)),
          child: Center(
              child: Text(title,
                  style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey,
                      fontWeight: FontWeight.bold))),
        ),
      ),
    );
  }

  // UPDATED FOOTER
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
        currentIndex: 2, // Set to 2 because 'Trips' is the 3rd item
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue[700],
        unselectedItemColor: Colors.blueGrey[300],
        backgroundColor: Colors.transparent,
        elevation: 0,
        onTap: (index) {
          final routes = ['/home', '/search', '/trips', '/friends', '/account'];
          // Use pushReplacementNamed for main navigation to keep the stack clean
          Navigator.pushReplacementNamed(context, routes[index]);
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