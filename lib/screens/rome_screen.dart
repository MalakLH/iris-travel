import 'package:flutter/material.dart';
import 'package:iris_travel/widgets/search.dart'; // This should contain ActivityCard

class RomeScreen extends StatelessWidget {
  const RomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(249, 252, 255, 1.0),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Image with Rome Info
              Stack(
                children: [
                  Container(
                    height: 250,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/Rome.jpg'), // Change to your image name
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {},
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/Italy.jpg'), // Or rome icon
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Rome',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Italy, Europe',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // Description
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Lorem ipsum dolor sit amet consectetur. Maecenas molestie ullamcorper nullam nibh nisi commodo lectus pharetra euismod. Mi aenean quis aliquam vitae. Rutrum laoreet phasellus elementum consectetur egestas vitae neque facilisis vel venenatis.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          '🌐 Language',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Hotels Section
              _buildSection(
                'Hotels',
                [
                  const ActivityCard(
                    imagePath: 'assets/images/lux hotel.jpg',
                    category: 'Luxury Hotel',
                    title: 'Hotel Hassler Roma',
                    duration: 'Check-in: 3PM, Check-out: 11AM',
                    rating: 5.0,
                    price: '\$120',
                  ),
                  const ActivityCard(
                    imagePath: 'assets/images/boutique hotel.jpg',
                    category: 'Boutique Hotel',
                    title: 'Hotel Raphael',
                    duration: 'Check-in: 2PM, Check-out: 12PM',
                    rating: 4.0,
                    price: '\$120',
                  ),
                ],
              ),

              // Culture Section
              _buildSection(
                'Culture',
                [
                  const ActivityCard(
                    imagePath: 'assets/images/Sistine Chapel.jpg',
                    category: 'Ancient Tour',
                    title: 'Vatican Museums & Sistine Chapel',
                    duration: '4 hours',
                    rating: 5.0,
                    price: '\$55',
                  ),
                  GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/monument');

                  },
                  child: const ActivityCard(
                    imagePath: 'assets/images/the_colosseum_rome_italy.jpg',
                    category: 'Ancient Tour',
                    title: 'Colosseum Tour',
                    duration: '3 hours',
                    rating: 5.0,
                    price: '\$45',
                  ),),
                ],
              ),

              // Nature Section
              _buildSection(
                'Nature',
                [
                  const ActivityCard(
                    imagePath: 'assets/images/italy park.jpg',
                    category: 'Park',
                    title: 'Villa Borghese Gardens',
                    duration: '2-4 hours',
                    rating: 5.0,
                    price: '\$8',
                  ),
                  const ActivityCard(
                    imagePath: 'assets/images/park.jpg',
                    category: 'Park',
                    title: 'Park Walk Ciao tu have fun',
                    duration: '1-3 hours',
                    rating: 4.0,
                    price: '\$4',
                  ),
                ],
              ),

              // Sports Section
              _buildSection(
                'Sports',
                [
                  const ActivityCard(
                    imagePath: 'assets/images/AS-ROMA-Stade.jpg',
                    category: 'Event',
                    title: 'AS Roma Football Match',
                    duration: '3 hours',
                    rating: 5.0,
                    price: '\$65',
                  ),
                  const ActivityCard(
                    imagePath: 'assets/images/tennis rome.jpg',
                    category: 'Activity',
                    title: 'Tennis at Foro Italico',
                    duration: '2 hours',
                    rating: 4.0,
                    price: '\$40',
                  ),
                ],
              ),

              // Shopping Section
              _buildSection(
                'Shopping',
                [
                  const ActivityCard(
                    imagePath: 'assets/images/negozio.jpg',
                    category: 'Luxury Shopping',
                    title: 'Via Condotti Designer Stores',
                    duration: '3-5 hours',
                    rating: 5.0,
                    price: 'Free',
                  ),
                  const ActivityCard(
                    imagePath: 'assets/images/monti.jpg',
                    category: 'Market',
                    title: 'Monti mercato rionale di via baccina',
                    duration: '1-2 hours',
                    rating: 4.0,
                    price: 'Free',
                  ),
                ],
              ),

              // Add space for bottom navigation bar
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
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
          currentIndex: 1,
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
              icon: Icon(Icons.person_outline),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> cards) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(
            height: 270,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: cards.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(
                    right: 16.0,
                    left: index == 0 ? 0.0 : 0.0,
                  ),
                  child: SizedBox(
                    width: 300,
                    child: cards[index],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}