import 'package:flutter/material.dart';
import '../models/activity.dart';

class MonumentScreen extends StatefulWidget {
  final Activity activity;
  const MonumentScreen({super.key, required this.activity});

  @override
  State<MonumentScreen> createState() => _MonumentScreenState();
}

class _MonumentScreenState extends State<MonumentScreen> {
  // Figma Theme Colors
  static const Color figmaNavy = Color(0xFF112130);
  static const Color figmaBurgundy = Color(0xFF8B0021);
  static const Color figmaLightBlue = Color(0xFFE8F1F9);
  static const Color figmaButtonDark = Color(0xFF1C2E3D);

  @override
  Widget build(BuildContext context) {
    final act = widget.activity;

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _buildBottomNav(context),
      body: CustomScrollView(
        slivers: [
          // 1. HEADER IMAGE
          _buildSliverHeader(act),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. TITLE & RATING
                  Text(
                    act.title,
                    style: const TextStyle(
                      color: figmaBurgundy,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildRatingRow(act),
                  const SizedBox(height: 12),

                  // 3. DYNAMIC SERVICE TAGS
                  _buildServiceTags(act.tags),

                  const SizedBox(height: 24),

                  // 4. QUICK INFO CHIPS
                  _buildQuickInfoChips(act),

                  const SizedBox(height: 32),

                  // 5. PRICE & ACTION BUTTON
                  _buildActionRow(act),

                  const SizedBox(height: 32),

                  // 6. WHAT'S INCLUDED
                  if (act.whatsIncluded.isNotEmpty) ...[
                    _buildSectionTitle("What's included"),
                    const SizedBox(height: 16),
                    ...act.whatsIncluded.map((item) =>
                        _buildListItem(item, Icons.check, Colors.blue)),
                    const SizedBox(height: 32),
                  ],

                  // 7. HIGHLIGHTS
                  if (act.highlights.isNotEmpty) ...[
                    _buildSectionTitle('Highlights'),
                    const SizedBox(height: 16),
                    ...act.highlights.map((item) => _buildListItem(
                        item, Icons.brightness_1, Colors.blue,
                        iconSize: 6)),
                    const SizedBox(height: 32),
                  ],

                  // 8. DESCRIPTION
                  _buildSectionTitle('Description'),
                  const SizedBox(height: 12),
                  Text(
                    act.description,
                    style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: figmaNavy.withOpacity(0.8)),
                  ),

                  const SizedBox(height: 32),

                  // 9. REVIEWS
                  if (act.reviews.isNotEmpty) ...[
                    _buildSectionTitle('Reviews'),
                    const SizedBox(height: 16),
                    ...act.reviews.map((review) => _buildReviewCard(review)),
                  ],

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- COMPONENT BUILDERS ---

  Widget _buildSliverHeader(Activity act) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: figmaNavy,
      leading: const BackButton(color: Colors.white),
      flexibleSpace: FlexibleSpaceBar(
        background: Image.network(
          act.imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              Container(color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildRatingRow(Activity act) {
    return Row(
      children: [
        ...List.generate(
            4, (_) => const Icon(Icons.star, color: figmaBurgundy, size: 18)),
        const SizedBox(width: 8),
        Text(
          "${act.rating}",
          style: const TextStyle(
              fontWeight: FontWeight.w500, color: Colors.black87),
        ),
      ],
    );
  }

  // THE NEW DYNAMIC TAGS METHOD
  Widget _buildServiceTags(List<String> tags) {
    if (tags.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: tags
          .map((tag) => Text(
                tag,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ))
          .toList(),
    );
  }

  Widget _buildQuickInfoChips(Activity act) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // 1. Duration (Already dynamic in your snippet)
          _infoChip(Icons.access_time, act.duration),
          const SizedBox(width: 12),

          // 2. Location (Now dynamic)
          _infoChip(Icons.location_on_outlined, act.location),
          const SizedBox(width: 12),

          // 3. Capacity (Now dynamic)
          _infoChip(Icons.people_outline, "Max ${act.maxParticipants}"),
        ],
      ),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: figmaLightBlue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.blueGrey),
          const SizedBox(width: 8),
          Text(text,
              style:
                  const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildActionRow(Activity act) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(act.price,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('per person',
                style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
        const Spacer(),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: figmaButtonDark,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: const Text('Select Dates & Book',
              style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildListItem(String text, IconData icon, Color color,
      {double iconSize = 18}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: iconSize),
          const SizedBox(width: 12),
          Expanded(
              child: Text(text,
                  style: const TextStyle(fontSize: 14, height: 1.4))),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
          fontSize: 20, fontWeight: FontWeight.bold, color: figmaNavy),
    );
  }

  Widget _buildReviewCard(Review review) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(review.name,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              Text(review.date,
                  style: const TextStyle(color: Colors.grey, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
              children: List.generate(
                  5,
                  (i) => Icon(Icons.star,
                      size: 14,
                      color: i < review.rating
                          ? figmaBurgundy
                          : Colors.grey[300]))),
          const SizedBox(height: 8),
          Text(review.comment,
              style:
                  TextStyle(color: Colors.black.withOpacity(0.7), height: 1.4)),
        ],
      ),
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
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.transparent,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined), label: 'Trips'),
          BottomNavigationBarItem(
              icon: Icon(Icons.people_outline), label: 'Friends'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Account'),
        ],
      ),
    );
  }
}
