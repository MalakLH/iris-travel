import 'package:flutter/material.dart';

class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final friends = [
      {'name': 'Ariana Grande', 'trips': 1, 'avatar': null},
      {'name': 'White man', 'trips': 1, 'avatar': null},
      {'name': 'Sharukhan', 'trips': 0, 'avatar': null},
      {'name': 'Shirine Wahab', 'trips': 3, 'avatar': null},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        import 'package:flutter/material.dart';

        class FriendsScreen extends StatelessWidget {
          const FriendsScreen({super.key});

          static const List<Map<String, dynamic>> sampleFriends = [
            {
              'name': 'Ariana Grande',
              'trips': 1,
              'avatar': 'https://randomuser.me/api/portraits/women/68.jpg'
            },
            {
              'name': 'White man',
              'trips': 1,
              'avatar': 'https://randomuser.me/api/portraits/men/32.jpg'
            },
            {
              'name': 'Sharukhan',
              'trips': 0,
              'avatar': 'https://randomuser.me/api/portraits/men/44.jpg'
            },
            {
              'name': 'Shirine Wahab',
              'trips': 3,
              'avatar': 'https://randomuser.me/api/portraits/women/47.jpg'
            },
          ];

          @override
          Widget build(BuildContext context) {
            final collaborators = [
              'https://randomuser.me/api/portraits/men/12.jpg',
              'https://randomuser.me/api/portraits/women/21.jpg',
              'https://randomuser.me/api/portraits/women/65.jpg',
              'https://randomuser.me/api/portraits/men/5.jpg',
            ];

            return Scaffold(
              backgroundColor: const Color(0xFFF7F9FB),
              body: SafeArea(
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Add a friend:', style: TextStyle(fontSize: 13, color: Colors.black87)),
                            const SizedBox(height: 8),
                            TextField(
                              decoration: InputDecoration(
                                hintText: 'Add friend by ID',
                                prefixIcon: const Icon(Icons.search, color: Colors.black54),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(color: Colors.grey.shade300, width: 1.2),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 1.4),
                                ),
                                isDense: true,
                              ),
                            ),

                            const SizedBox(height: 20),
                            const Text('Upcoming trips:', style: TextStyle(fontSize: 13, color: Colors.black87)),
                            const SizedBox(height: 10),

                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade300, width: 1.2),
                                color: Colors.white,
                              ),
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'The trip that left the group chat',
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                  ),
                                  const SizedBox(height: 12),
                                  const Text('Collaborators:', style: TextStyle(fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 8),
                                  SizedBox(
                                    height: 40,
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: collaborators.asMap().entries.map((entry) {
                                        final i = entry.key;
                                        final url = entry.value;
                                        return Positioned(
                                          left: i * 28.0,
                                          child: CircleAvatar(
                                            radius: 18,
                                            backgroundColor: Colors.grey.shade200,
                                            backgroundImage: NetworkImage(url),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Row(
                                    children: [
                                      const Text('Total budget:', style: TextStyle(color: Colors.black54)),
                                      const SizedBox(width: 6),
                                      const Text('3000\$', style: TextStyle(fontWeight: FontWeight.bold)),
                                      const Spacer(),
                                      const Text('Budget left:', style: TextStyle(color: Colors.black54)),
                                      const SizedBox(width: 6),
                                      const Text('1200\$', style: TextStyle(fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),
                            const Text('Friends:', style: TextStyle(fontSize: 13, color: Colors.black87)),
                            const SizedBox(height: 10),

                            Column(
                              children: sampleFriends.map((f) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: Colors.grey.shade300, width: 1.2),
                                      color: Colors.white,
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                    child: Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 26,
                                          backgroundColor: Colors.grey.shade200,
                                          backgroundImage: NetworkImage(f['avatar'] as String),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(f['name'] as String, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            const Text('trips together:', style: TextStyle(color: Colors.black54, fontSize: 12)),
                                            const SizedBox(height: 4),
                                            Text('${f['trips']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),

                            const SizedBox(height: 80),
                          ],
                        ),
                      ),
                    ),

                    // Bottom navigation
                    Container(
                      height: 64,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border(top: BorderSide(color: Colors.grey.shade200)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildNavItem(Icons.home_outlined, 'Home', false, context),
                          _buildNavItem(Icons.search, 'Search', false, context),
                          _buildNavItem(Icons.card_travel_outlined, 'Trips', false, context),
                          _buildNavItem(Icons.people_alt_outlined, 'Friends', true, context),
                          _buildNavItem(Icons.person_outline, 'Account', false, context),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          Widget _buildNavItem(IconData icon, String label, bool active, BuildContext context) {
            return InkWell(
              onTap: () {
                switch (label) {
                  case 'Home':
                    Navigator.pushReplacementNamed(context, '/home');
                    break;
                  case 'Search':
                    Navigator.pushReplacementNamed(context, '/search');
                    break;
                  case 'Friends':
                    // already here
                    break;
                  default:
                    Navigator.pushReplacementNamed(context, '/home');
                }
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: active ? Colors.blue : Colors.grey, size: 22),
                  const SizedBox(height: 4),
                  Text(label, style: TextStyle(color: active ? Colors.blue : Colors.grey, fontSize: 11)),
                ],
              ),
            );
          }
        }
    );
