import 'package:flutter/material.dart';
import '../data/cities.dart';
import '../widgets/city_chip.dart';

class CitiesScreen extends StatelessWidget {
  const CitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      // AppBar (Barre du haut)
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: const Icon(Icons.account_circle,
                  size: 32, color: Colors.black87),
              onPressed: () {
                // Ce petit bouton en haut permet aussi d'ouvrir le compte
                Navigator.pushNamed(context, '/account');
              },
            ),
          ),
        ],
      ),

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
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Image.asset('assets/images/logo.png', height: 120),

                const SizedBox(height: 20),

                const Text(
                  "Let's go places",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                Wrap(
                  spacing: 12,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: cities
                      .map(
                        (city) => CityChip(
                          label: city,
                          onTap: () {
                            Navigator.pushReplacementNamed(context, '/home');
                          },
                        ),
                      )
                      .toList(),
                ),

                const SizedBox(height: 20), // Un peu d'espace en bas de page

              ],
            ),
          ),
        ),
      ),
    );
  }
}