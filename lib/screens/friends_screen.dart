import 'package:flutter/material.dart';

class FriendsScreenNew extends StatelessWidget {
  const FriendsScreenNew({super.key});

  // Figma-specific color constants
  static const Color figmaNavy = Color(0xFF112130);
  static const Color figmaGreyText = Color(0xFF64748B);
  static const Color figmaBg = Color(0xFFF8FAFC);

  // List of "True Images" for the friends section
  static const List<Map<String, dynamic>> sampleFriends = [
    {
      'name': 'Ariana Grande',
      'trips': 1,
      'avatar':
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150'
    },
    {
      'name': 'Julian Casablancas',
      'trips': 1,
      'avatar':
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150'
    },
    {
      'name': 'Sharukhan',
      'trips': 0,
      'avatar':
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150'
    },
    {
      'name': 'Shirine Wahab',
      'trips': 3,
      'avatar':
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150'
    },
  ];

  @override
  Widget build(BuildContext context) {
    // True Images for the collaborators stack
    final collaborators = [
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100',
      'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100',
      'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100',
      'https://images.unsplash.com/photo-1552058544-f2b08422138a?w=100',
    ];

    return Scaffold(
      backgroundColor: figmaBg,
      // --- FUNCTIONAL FOOTER WITH NAVIGATION ---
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
          currentIndex: 3, // Set to 3 to highlight "Friends" as active
          selectedItemColor: Colors.blue,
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
                icon: Icon(Icons.home_outlined), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(
                icon: Icon(Icons.shopping_bag_outlined), label: 'Trips'),
            BottomNavigationBarItem(
                icon: Icon(Icons.people_outline), label: 'Friends'),
            BottomNavigationBarItem(
                icon: Icon(Icons.person_outline), label: 'Account'),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add a friend:',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: figmaNavy)),
              const SizedBox(height: 12),

              // Capsule Search Bar
              TextField(
                decoration: InputDecoration(
                  hintText: 'Add friend by ID',
                  hintStyle:
                      const TextStyle(color: figmaGreyText, fontSize: 14),
                  prefixIcon: const Icon(Icons.search, color: figmaNavy),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: figmaNavy, width: 1.0),
                  ),
                ),
              ),

              const SizedBox(height: 30),
              const Text('Upcoming trips:',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: figmaNavy)),
              const SizedBox(height: 12),

              // Trip Card
              _buildTripCard(collaborators),

              const SizedBox(height: 30),
              const Text('Friends:',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: figmaNavy)),
              const SizedBox(height: 12),

              // Friends List
              ...sampleFriends.map((f) => _buildFriendItem(f)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTripCard(List<String> collaborators) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: figmaNavy, width: 1.0),
        color: Colors.white,
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'The trip that left the group chat',
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 16, color: figmaNavy),
          ),
          const SizedBox(height: 16),
          const Text('Collaborators:',
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 13, color: figmaNavy)),
          const SizedBox(height: 10),

          // Overlapping Avatar Stack with True Images
          SizedBox(
            height: 40,
            child: Stack(
              children: List.generate(collaborators.length, (i) {
                return Positioned(
                  left: i * 28.0,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 18,
                      backgroundImage: NetworkImage(collaborators[i]),
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 20),
          Row(
            children: const [
              Text('Total budget: ',
                  style: TextStyle(color: figmaNavy, fontSize: 13)),
              Text('3000\$',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: figmaNavy)),
              Spacer(),
              Text('Budget left: ',
                  style: TextStyle(color: figmaNavy, fontSize: 13)),
              Text('1200\$',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: figmaNavy)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFriendItem(Map<String, dynamic> f) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: figmaNavy, width: 1.0),
        color: Colors.white,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage(f['avatar'] as String),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              f['name'] as String,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.bold, color: figmaNavy),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('trips together:',
                  style: TextStyle(color: figmaNavy, fontSize: 11)),
              Text('${f['trips']}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: figmaNavy)),
            ],
          ),
        ],
      ),
    );
  }
}