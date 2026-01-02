import 'package:flutter/material.dart';
import '../widgets/destination.dart';
import '../widgets/search.dart';

class MainHomeScreen extends StatelessWidget {
	const MainHomeScreen({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			backgroundColor: const Color(0xFFF8FBFF),
			bottomNavigationBar: _buildBottomNav(context),
			body: SingleChildScrollView(
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						const SizedBox(height: 16),
						const Padding(
							padding: EdgeInsets.symmetric(horizontal: 20),
							child: Text(
								'Home',
								style: TextStyle(
									fontSize: 28,
									fontWeight: FontWeight.bold,
									color: Color(0xFF9AA6B2),
								),
							),
						),
						const SizedBox(height: 12),
						_buildBanner(),
						const SizedBox(height: 16),
						Padding(
							padding: const EdgeInsets.symmetric(horizontal: 20),
							child: _buildLocationPrompt(),
						),
						const SizedBox(height: 24),
						_buildSectionTitle('Recently viewed'),
						const SizedBox(height: 12),
						_buildDestinationList([
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/rome');

                  },
							  child: const DestinationCard(
								imageUrl: 'assets/images/rome.jpg',
								city: 'Rome',
								country: 'Italy',
							),),
						]),
						const SizedBox(height: 24),
						_buildSectionTitle('Based on your search in Rome'),
						const SizedBox(height: 12),
						_buildActivityList([
							const ActivityCard(
								imagePath: 'assets/images/park.jpg',
								category: 'Park',
								title: 'Park Bella Ciao to have fun and chill with your family',
								duration: '1 day',
								rating: 4,
								price: '4\$',
							),
							const ActivityCard(
								imagePath: 'assets/images/guided.jpg',
								category: 'Guided Tour',
								title: 'Colosseum : Underground and Ancient Rome Tour',
								duration: '3 hours',
								rating: 5,
								price: '56\$',
							),
						]),
						const SizedBox(height: 24),
						_buildSectionTitle('Explore more in Italy'),
						const SizedBox(height: 12),
						_buildActivityList([
							const ActivityCard(
								imagePath: 'assets/images/guided tour.jpg',
								category: 'Guided Tour',
								title: 'Milan : Milan Cathedral Direct Entrance',
								duration: '2 hours',
								rating: 5,
								price: '32\$',
							),
							const ActivityCard(
								imagePath: 'assets/images/class.jpg',
								category: 'Class - Small Group',
								title: 'Napolitan Secrets : Pasta & Tiramissu Class',
								duration: '3 hours',
								rating: 5,
								price: '76\$',
							),
						]),
						const SizedBox(height: 24),
						_buildSectionTitle('Unforgettable experiences around the world'),
						const SizedBox(height: 12),
						_buildActivityList([
							const ActivityCard(
								imagePath: 'assets/images/rocks.jpg',
								category: 'Guided Tour',
								title: 'From Denver: Red Rocks , Evergreen, and Echo Lake Tour',
								duration: '3 hours',
								rating: 4,
								price: '43\$',
							),
							const ActivityCard(
								imagePath: 'assets/images/palau.jpg',
								category: 'Guided Tour',
								title: 'Barcelona : Paulu de la Musica guided tour',
								duration: '2 hours',
								rating: 5,
								price: '17\$',
							),
						]),
						const SizedBox(height: 24),
						_buildSectionTitle('More destinations around the world'),
						const SizedBox(height: 12),
						_buildDestinationList([
							const DestinationCard(
								imageUrl: 'assets/images/Paris.jpg',
								city: 'Paris',
								country: 'France',
							),
							const DestinationCard(
								imageUrl: 'assets/images/London.jpg',
								city: 'London',
								country: 'United Kingdom',
							),
						]),
						const SizedBox(height: 24),
					],
				),
			),
		);
	}

	Widget _buildSectionTitle(String title) {
		return Padding(
			padding: const EdgeInsets.symmetric(horizontal: 20),
			child: Text(
				title,
				style: const TextStyle(
					fontSize: 18,
					fontWeight: FontWeight.w700,
					color: Color(0xFF1A2E46),
				),
			),
		);
	}

	Widget _buildDestinationList(List<Widget> items) {
		return SizedBox(
			height: 220,
			child: SingleChildScrollView(
				scrollDirection: Axis.horizontal,
				padding: const EdgeInsets.symmetric(horizontal: 20),
				child: Row(
					children: [
						for (int i = 0; i < items.length; i++) ...[
							items[i],
							if (i != items.length - 1) const SizedBox(width: 16),
						]
					],
				),
			),
		);
	}

	Widget _buildActivityList(List<Widget> items) {
		return SizedBox(
			height: 290,
			child: SingleChildScrollView(
				scrollDirection: Axis.horizontal,
				padding: const EdgeInsets.symmetric(horizontal: 20),
				child: Row(
					children: [
						for (int i = 0; i < items.length; i++) ...[
							SizedBox(width: 230, child: items[i]),
							if (i != items.length - 1) const SizedBox(width: 16),
						]
					],
				),
			),
		);
	}

	Widget _buildBanner() {
		return Stack(
			children: [
				ClipRRect(
					borderRadius: BorderRadius.circular(12),
					child: Image.network(
						'https://picsum.photos/seed/lake/800/300',
						height: 200,
						width: double.infinity,
						fit: BoxFit.cover,
					),
				),
				Positioned(
					left: 20,
					right: 20,
					bottom: 16,
					child: Container(
						padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
						decoration: BoxDecoration(
							color: Colors.white,
							borderRadius: BorderRadius.circular(30),
							boxShadow: [
								BoxShadow(
									color: Colors.black.withOpacity(0.1),
									blurRadius: 10,
									offset: const Offset(0, 4),
								),
							],
						),
						child: const Row(
							children: const [
								Icon(Icons.search, color: Colors.grey),
								SizedBox(width: 12),
								Expanded(
									child: Text(
										'Places to go, things to do, hotels...',
										style: TextStyle(
											color: Colors.grey,
											fontSize: 14,
										),
									),
								),
							],
						),
					),
				),
			],
		);
	}

	Widget _buildLocationPrompt() {
		return Row(
			crossAxisAlignment: CrossAxisAlignment.center,
			children: [
				Container(
					height: 44,
					width: 44,
					decoration: BoxDecoration(
						color: Colors.white,
						shape: BoxShape.circle,
						boxShadow: [
							BoxShadow(
								color: Colors.black.withOpacity(0.05),
								blurRadius: 8,
								offset: const Offset(0, 3),
							),
						],
					),
					child: const Icon(Icons.location_on, color: Colors.blue),
				),
				const SizedBox(width: 12),
				const Expanded(
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Text(
								'Epic Experiences nearby',
								style: TextStyle(
									fontSize: 16,
									fontWeight: FontWeight.w700,
									color: Color(0xFF1A2E46),
								),
							),
							SizedBox(height: 4),
							Text(
								'Allow location access',
								style: TextStyle(
									fontSize: 13,
									color: Colors.grey,
								),
							),
						],
					),
				),
				const Icon(Icons.arrow_forward, color: Colors.blue),
			],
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
				currentIndex: 0,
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
		);
	}
}
