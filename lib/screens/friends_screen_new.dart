import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  static const Color figmaNavy = Color(0xFF112130);
  static const Color figmaGreyText = Color(0xFF64748B);
  static const Color figmaBg = Color(0xFFF8FAFC);

  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = false;

  Future<void> _addFriend() async {
    final String email = _searchController.text.trim();
    if (email.isEmpty) return;

    setState(() => _isLoading = true);

    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) return;

      final userQuery = await FirebaseFirestore.instance
          .collection('users')
          .where('email', isEqualTo: email)
          .get();

      if (userQuery.docs.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text("Utilisateur non trouvé avec cet email.")),
        );
      } else {
        final friendDoc = userQuery.docs.first;
        final friendData = friendDoc.data();

        if (friendDoc.id == currentUser.uid) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text("Vous ne pouvez pas vous ajouter vous-même.")),
          );
          return;
        }

        await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUser.uid)
            .collection('friends')
            .doc(friendDoc.id)
            .set({
          'name': friendData['displayName'] ?? 'Ami sans nom',
          'avatar': friendData['photoUrl'] ??
              'https://ui-avatars.com/api/?name=${friendData['displayName']}',
          'email': friendData['email'],
          'addedAt': FieldValue.serverTimestamp(),
          'trips': 0,
        });

        _searchController.clear();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Ami ajouté !")),
        );
      }
    } catch (e) {
      print("Erreur: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: figmaBg,
      // INTEGRATED THE NEW GRADIENT FOOTER
      bottomNavigationBar: _buildBottomNav(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add a friend:',
                  style:
                      TextStyle(fontWeight: FontWeight.bold, color: figmaNavy, fontSize: 18)),
              const SizedBox(height: 12),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Enter friend email',
                  prefixIcon: const Icon(Icons.search, color: figmaNavy),
                  suffixIcon: _isLoading
                      ? const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : IconButton(
                          icon: const Icon(Icons.add_circle, color: Colors.blue),
                          onPressed: _addFriend),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.black12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              const Text('My Friends:',
                  style:
                      TextStyle(fontWeight: FontWeight.bold, color: figmaNavy, fontSize: 18)),
              const SizedBox(height: 12),
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .doc(FirebaseAuth.instance.currentUser?.uid)
                    .collection('friends')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final friends = snapshot.data!.docs;
                  
                  if (friends.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: Text("No friends added yet.", style: TextStyle(color: Colors.grey)),
                    );
                  }

                  return Column(
                    children: friends
                        .map((doc) => _buildFriendItem(
                            doc.data() as Map<String, dynamic>))
                        .toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFriendItem(Map<String, dynamic> f) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ]
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(f['avatar']),
            radius: 24,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(f['name'],
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: figmaNavy, fontSize: 16)),
                Text(f['email'] ?? '',
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.chat_bubble_outline, color: Colors.blue, size: 20),
        ],
      ),
    );
  }

  // THE NEW REVISED FOOTER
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
        currentIndex: 3, // Set to 3 for 'Friends'
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue[700],
        unselectedItemColor: Colors.blueGrey[300],
        backgroundColor: Colors.transparent,
        elevation: 0,
        onTap: (index) {
          if (index == 3) return; // Already on Friends
          final routes = ['/home', '/search', '/trips', '/friends', '/account'];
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