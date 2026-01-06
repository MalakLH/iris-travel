import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  bool _notificationsEnabled = true;
  final User? user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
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
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- HEADER ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hi ${user?.displayName ?? 'Traveler'}!',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          user?.email ?? 'No email found',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    const CircleAvatar(
                      radius: 28,
                      backgroundImage: AssetImage('assets/images/person.png'),
                      backgroundColor: Colors.grey,
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                _buildPromoBanner(),
                const SizedBox(height: 24),

                // --- SECTION: ESSENTIALS ---
                _buildSectionTitle("Essentials"),
                _buildSectionContainer(
                  children: [
                    _buildListTile(Icons.person_outline, "Profile",
                        hasArrow: false),
                    _buildDivider(),
                    _buildListTile(Icons.attach_money, "Currency",
                        trailingText: "USD \$"),
                    _buildDivider(),
                    _buildListTile(Icons.language, "Language",
                        trailingText: "English"),
                    _buildDivider(),
                    ListTile(
                      leading: const Icon(Icons.notifications_none,
                          color: Colors.grey),
                      title: const Text("Notifications",
                          style: TextStyle(fontSize: 15, color: Colors.grey)),
                      trailing: Switch(
                        value: _notificationsEnabled,
                        activeColor: Colors.blue,
                        onChanged: (val) {
                          setState(() => _notificationsEnabled = val);
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // --- SECTION: THINK TWICE ---
                _buildSectionTitle("Think twice"),
                _buildSectionContainer(
                  children: [
                    _buildListTile(Icons.delete_outline, "Delete account"),
                    _buildDivider(),
                    _buildListTile(
                      Icons.logout,
                      "Sign out",
                      textColor: const Color.fromARGB(255, 141, 13, 4),
                      iconColor: const Color.fromARGB(255, 141, 13, 4),
                      onTap: () async {
                        await FirebaseAuth.instance.signOut();
                        if (mounted) {
                          Navigator.pushNamedAndRemoveUntil(
                              context, '/login', (route) => false);
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  // --- HELPER METHODS ---

  Widget _buildPromoBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Ditch the mail, get app alerts",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text("Get amazing deals, just when u need them.",
                    style: TextStyle(color: Colors.grey[600], fontSize: 12)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1F2937),
                foregroundColor: Colors.white),
            child: const Text("Notify me!"),
          )
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
      child: Text(title,
          style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87)),
    );
  }

  Widget _buildSectionContainer({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.blueGrey.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      indent: 50,
      endIndent: 16,
      color: Colors.grey.shade100,
    );
  }

  Widget _buildListTile(IconData icon, String title,
      {String? trailingText,
      bool hasArrow = true,
      Color textColor = const Color(0xFF757575),
      Color iconColor = const Color.fromARGB(255, 63, 80, 167),
      VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: TextStyle(fontSize: 15, color: textColor)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null)
            Text(trailingText,
                style: const TextStyle(color: Colors.grey, fontSize: 14)),
          if (hasArrow) ...[
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey)
          ],
        ],
      ),
      onTap: onTap,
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
      currentIndex: 4,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.transparent,
      elevation: 0,
      onTap: (index) {
        final routes = ['/home', '/search', '/trips', '/friends', '/account'];
        Navigator.pushNamed(context, routes[index]);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined), label: 'Trips'),
        BottomNavigationBarItem(
            icon: Icon(Icons.people_outline), label: 'Friends'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
      ],
    ),
  );
}
}
