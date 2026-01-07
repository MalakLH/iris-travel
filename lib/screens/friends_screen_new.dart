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

        // Utilisation de displayName et photoUrl de TA base de données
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
      bottomNavigationBar: _buildBottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add a friend:',
                  style:
                      TextStyle(fontWeight: FontWeight.bold, color: figmaNavy)),
              const SizedBox(height: 12),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Enter friend email',
                  prefixIcon: const Icon(Icons.search, color: figmaNavy),
                  suffixIcon: _isLoading
                      ? const CircularProgressIndicator()
                      : IconButton(
                          icon:
                              const Icon(Icons.add_circle, color: Colors.blue),
                          onPressed: _addFriend),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: figmaNavy),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              const Text('My Friends:',
                  style:
                      TextStyle(fontWeight: FontWeight.bold, color: figmaNavy)),
              const SizedBox(height: 12),
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .doc(FirebaseAuth.instance.currentUser?.uid)
                    .collection('friends')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData)
                    return const Center(child: CircularProgressIndicator());
                  final friends = snapshot.data!.docs;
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
        border: Border.all(color: figmaNavy),
      ),
      child: Row(
        children: [
          CircleAvatar(backgroundImage: NetworkImage(f['avatar'])),
          const SizedBox(width: 14),
          Text(f['name'],
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: figmaNavy)),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: 3, // L'index 3 correspond à 'Friends'
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      // --- AJOUT DE LA LOGIQUE DE NAVIGATION ICI ---
      onTap: (index) {
        // Si on clique sur l'onglet où on est déjà (Friends), on ne fait rien
        if (index == 3) return;

        final routes = ['/home', '/search', '/trips', '/friends', '/account'];

        // On navigue vers la route correspondante
        Navigator.pushNamed(context, routes[index]);
      },
      // ----------------------------------------------
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.card_travel), label: 'Trips'),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Friends'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
      ],
    );
  }
}
