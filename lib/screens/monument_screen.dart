import 'package:flutter/material.dart';

class MonumentScreen extends StatefulWidget {
  const MonumentScreen({super.key});

  @override
  State<MonumentScreen> createState() => _MonumentScreenState();
}

class _MonumentScreenState extends State<MonumentScreen> {
  int _selectedIndex = 1; // Set to 1 to match your footer code's currentIndex

  // Exact colors from your Figma screenshots
  static const Color figmaNavy = Color(0xFF112130);
  static const Color figmaBurgundy = Color(0xFF8B0021);
  static const Color figmaLightBlue = Color(0xFFE8F1F9);
  static const Color figmaTextGrey = Color(0xFF64748B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _buildBottomNav(),
      body: CustomScrollView(
        slivers: [
          _buildSliverHeader(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildQuickInfoChips(),
                  const SizedBox(height: 24),
                  _buildBookingRow(),
                  const SizedBox(height: 32),
                  _buildSectionTitle("What's included"),
                  const SizedBox(height: 12),
                  _buildCheckList(),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Highlights'),
                  const SizedBox(height: 12),
                  _buildBulletList(),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Description'),
                  const SizedBox(height: 12),
                  const Text(
                    'Lorem ipsum dolor sit amet consectetur. Lectus malesuada potenti arcu urna cras scelerisque. Fringilla pellentesque ut non iaculis mi elementum vitae gravida. Duis pellentesque id pellentesque odio malesuada id gravida libero.',
                    style: TextStyle(
                        color: Colors.black87, height: 1.5, fontSize: 14),
                  ),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Reviews'),
                  const SizedBox(height: 16),
                  _buildReviewItem('Sarah M.', 'Nov 2025'),
                  _buildReviewItem('James T.', 'Nov 2025'),
                  _buildReviewItem('James T.', 'Oct 2025'),
                  const SizedBox(height: 32),
                  _buildSectionTitle('More experiences in Rome'),
                  const SizedBox(height: 16),
                  _buildExperienceList(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- HEADER WITH ENHANCED FADING ---
  Widget _buildSliverHeader() {
    return SliverAppBar(
      expandedHeight: 380,
      pinned: true,
      elevation: 0,
      stretch: true,
      backgroundColor: figmaNavy,
      leading: const BackButton(color: Colors.white),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Using NetworkImage for demonstration so you can see the effect immediately
            Image.network(
              'https://images.unsplash.com/photo-1552832230-c0197dd311b5?w=800',
              fit: BoxFit.cover,
            ),
            // --- INCREASED FADING GRADIENT ---
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  // Added multiple stops to make the fade start earlier and feel deeper
                  stops: const [0.0, 0.4, 0.7, 1.0],
                  colors: [
                    Colors.black.withOpacity(0.2), // Slight tint at top
                    Colors.transparent, // Clear in upper middle
                    Colors.black.withOpacity(0.6), // Start of the deep fade
                    Colors.black.withOpacity(0.9), // Solid dark at the bottom
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 25,
              left: 20,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Colosseum: Underground & Ancient Rome Tour',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _starRow(4),
                      const SizedBox(width: 8),
                      const Text('4.8 (1.247 reviews)',
                          style:
                              TextStyle(color: Colors.white70, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Skip-the-line    Small group    Expert guide',
                    style: TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- FUNCTIONAL FOOTER WITH NAVIGATION ---
  Widget _buildBottomNav() {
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
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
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
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        elevation: 0,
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
            icon: Icon(Icons.person_outline),
            label: 'Account',
          ),
        ],
      ),
    );
  }

  // --- UI COMPONENTS ---

  Widget _buildBookingRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('55\$',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text('per person',
                style: TextStyle(color: Colors.black54, fontSize: 13)),
          ],
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: figmaNavy,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('Select Dates & Book',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildQuickInfoChips() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _infoChip(Icons.access_time, '3 hours'),
        _infoChip(Icons.location_on_outlined, 'Rome, Italy'),
        _infoChip(Icons.person_outline, 'Max 1'),
      ],
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
          color: figmaLightBlue, borderRadius: BorderRadius.circular(15)),
      child: Row(
        children: [
          Icon(icon, size: 16, color: figmaTextGrey),
          const SizedBox(width: 6),
          Text(text,
              style:
                  const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildCheckList() {
    final items = [
      'Skip-the-line entrance',
      'Access to Underground',
      'Expert guide',
      'Roman Forum visit',
      'Small group',
      'Headsets included'
    ];
    return Column(
      children: items
          .map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(children: [
                  const Icon(Icons.check, color: Colors.blueAccent, size: 20),
                  const SizedBox(width: 12),
                  Text(e, style: const TextStyle(fontSize: 14)),
                ]),
              ))
          .toList(),
    );
  }

  Widget _buildBulletList() {
    final items = [
      'Explore underground chambers',
      'Walk on the Arena Floor',
      'Discover 2,000 years of history',
      'Visit Palatine Hill'
    ];
    return Column(
      children: items
          .map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ',
                          style: TextStyle(
                              color: Colors.blueAccent,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                      Expanded(
                          child: Text(e,
                              style:
                                  const TextStyle(fontSize: 14, height: 1.4))),
                    ]),
              ))
          .toList(),
    );
  }

  Widget _buildReviewItem(String name, String date) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15)),
              Text(date,
                  style: const TextStyle(color: Colors.black54, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 4),
          _starRow(5),
          const SizedBox(height: 8),
          const Text(
            'Lorem ipsum dolor sit amet consectetur. Consequat eget diam ac enim mi cursus. Mauris sit gravida purus quam ultricies amet hendrerit.',
            style: TextStyle(color: Colors.black87, fontSize: 14, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceList() {
    return SizedBox(
      height: 280,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _expCard('Park', 'Park Bella Ciao family fun', '1 day', '4\$',
              'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=400'),
          const SizedBox(width: 16),
          _expCard(
              'Guided Tour',
              'Colosseum: Underground Tour',
              '3 hours',
              '55\$',
              'https://images.unsplash.com/photo-1552832230-c0197dd311b5?w=400'),
        ],
      ),
    );
  }

  Widget _expCard(
      String cat, String title, String dur, String price, String img) {
    return Container(
      width: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.network(img,
                    height: 120, width: 220, fit: BoxFit.cover),
              ),
              const Positioned(
                  top: 8,
                  right: 8,
                  child: CircleAvatar(
                      radius: 14,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.favorite_border,
                          size: 16, color: Colors.black))),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(cat,
                    style: const TextStyle(
                        color: Colors.blueAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 12)),
                const SizedBox(height: 4),
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(dur,
                    style:
                        const TextStyle(color: Colors.black54, fontSize: 12)),
                const SizedBox(height: 4),
                _starRow(4),
                const SizedBox(height: 8),
                Text('$price per person',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) => Text(title,
      style: const TextStyle(
          fontSize: 18, fontWeight: FontWeight.bold, color: figmaNavy));

  Widget _starRow(int count) {
    return Row(
      children: List.generate(
          5,
          (i) => Icon(
                Icons.star,
                size: 14,
                color: i < count ? figmaBurgundy : Colors.grey.shade300,
              )),
    );
  }
}