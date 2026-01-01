import 'package:flutter/material.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  bool _notificationsEnabled = true;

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
                // --- HEADER (Nom + Email + Avatar) ---
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hi Foulen!',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'foulen.fouleni@gmail.com',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: AssetImage('assets/images/person.png'),
                      backgroundColor: Colors.grey,
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // --- BANNIÈRE PROMO ---
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(color: Colors.white),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Ditch the mail, get app alerts",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Get amazing deals, just when u need them.",
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1F2937),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                        ),
                        child: const Text("Notify me!"),
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // --- SECTION ESSENTIALS ---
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
                          setState(() {
                            _notificationsEnabled = val;
                          });
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // --- SECTION SUPPORT ---
                _buildSectionTitle("Support"),
                _buildSectionContainer(
                  children: [
                    _buildListTile(Icons.info_outline, "About Iris Travel"),
                    _buildDivider(),
                    _buildListTile(Icons.help_outline, "Help Center"),
                    _buildDivider(),
                    _buildListTile(Icons.chat_bubble_outline, "Chat with us"),
                  ],
                ),

                const SizedBox(height: 24),

                // --- SECTION FEEDBACK ---
                _buildSectionTitle("Feedback"),
                _buildSectionContainer(
                  children: [
                    _buildListTile(Icons.info_outline, "Leave feedback"),
                    _buildDivider(),
                    _buildListTile(Icons.star_outline, "Rate the app"),
                  ],
                ),

                const SizedBox(height: 24),

                // --- SECTION LEGAL ---
                _buildSectionTitle("Legal"),
                _buildSectionContainer(
                  children: [
                    _buildListTile(
                        Icons.info_outline, "General terms and conditions"),
                    _buildDivider(),
                    _buildListTile(Icons.gavel_outlined, "Legal notice"),
                    _buildDivider(),
                    _buildListTile(
                        Icons.privacy_tip_outlined, "Privacy notice"),
                  ],
                ),

                const SizedBox(height: 24),

                // --- SECTION THINK TWICE ---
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
                      onTap: () {
                        Navigator.pushNamedAndRemoveUntil(
                            context, '/login', (route) => false);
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

      // --- BARRE DE NAVIGATION (FOOTER) ---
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
          backgroundColor:
              Colors.transparent, // Transparent pour laisser voir le gradient
          type: BottomNavigationBarType.fixed,
          currentIndex: 4, // 4 = Account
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
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              label: 'Trips',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              label: 'Friends',
            ),
            BottomNavigationBarItem(
              // J'utilise 'person' (plein) ici car c'est l'onglet actif
              icon: Icon(Icons.person),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS HELPERS ---
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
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
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.white),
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
        color: Colors.grey.shade100);
  }

  Widget _buildListTile(
    IconData icon,
    String title, {
    String? trailingText,
    bool hasArrow = true,
    Color textColor = const Color(0xFF757575),
    Color iconColor = const Color.fromARGB(255, 63, 80, 167),
    VoidCallback? onTap,
  }) {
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
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ]
        ],
      ),
      onTap: onTap,
    );
  }
}
