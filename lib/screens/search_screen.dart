import 'package:flutter/material.dart';
import '../widgets/destination_card.dart';


class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Search Bar
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.blue.shade700, width: 2),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Places to go, things to do, hotels...',
                            hintStyle: TextStyle(color: Colors.grey.shade600),
                            prefixIcon: Icon(Icons.search, color: Colors.grey.shade700),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 15,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Recently Searched Section
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Recently searched',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              'Clear',
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      // Rome Card
                      const DestinationCard(
                        imagePath: 'assets/images/Italy.jpg',
                        title: 'Rome',
                        subtitle: 'Italy, Europe',
                      ),
                      const SizedBox(height: 30),

                      // Suggestions Section
                      const Text(
                        'Suggestions',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),

                      // Paris Card
                      const DestinationCard(
                        imagePath: 'assets/images/paris.jpg',
                        title: 'Paris',
                        subtitle: 'France, Europe',
                      ),
                      const SizedBox(height: 15),

                      // Barcelona Card
                      const DestinationCard(
                        imagePath: 'assets/images/barcelona.jpg',
                        title: 'Barcelona',
                        subtitle: 'Spain, Europe',
                      ),
                      const SizedBox(height: 15),

                      // London Card
                      const DestinationCard(
                        imagePath: 'assets/images/london.jpg',
                        title: 'London',
                        subtitle: 'UK, Europe',
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom Navigation Bar
            Container(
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
                      Navigator.pushReplacementNamed(context, '/home');
                      break;
                    case 1:
                      // already on search
                      break;
                    case 2:
                      // trips route not implemented yet - fallback to home
                      Navigator.pushReplacementNamed(context, '/home');
                      break;
                    case 3:
                      Navigator.pushReplacementNamed(context, '/friends');
                      break;
                    case 4:
                      // account route not implemented - fallback to home
                      Navigator.pushReplacementNamed(context, '/home');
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
          ],
        ),
      ),)

    );
  }
}