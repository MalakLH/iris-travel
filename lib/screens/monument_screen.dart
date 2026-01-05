import 'package:flutter/material.dart';
import '../models/activity.dart';

class MonumentScreen extends StatefulWidget {
  final Activity activity;
  const MonumentScreen({super.key, required this.activity});

  @override
  State<MonumentScreen> createState() => _MonumentScreenState();
}

class _MonumentScreenState extends State<MonumentScreen> {
  // Theme Colors
  static const Color figmaNavy = Color(0xFF112130);
  static const Color figmaBurgundy = Color(0xFF8B0021);
  static const Color figmaLightBlue = Color(0xFFE8F1F9);

  @override
  Widget build(BuildContext context) {
    final act = widget.activity;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // 1. DYNAMIC HEADER (Image + Title)
          _buildSliverHeader(act),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. DYNAMIC INFO CHIPS
                  _buildQuickInfoRow(act),
                  const SizedBox(height: 24),

                  // 3. DYNAMIC BOOKING SECTION
                  _buildBookingRow(act),
                  const Divider(height: 60, thickness: 1, color: figmaLightBlue),

                  // 4. DYNAMIC WHAT'S INCLUDED (Only shows if data exists)
                  if (act.whatsIncluded.isNotEmpty) ...[
                    _buildSectionTitle("What's included"),
                    const SizedBox(height: 16),
                    ...act.whatsIncluded.map((item) => _buildListItem(item, Icons.check_circle_outline, Colors.blue)),
                    const SizedBox(height: 32),
                  ],

                  // 5. DYNAMIC HIGHLIGHTS (Only shows if data exists)
                  if (act.highlights.isNotEmpty) ...[
                    _buildSectionTitle('Experience Highlights'),
                    const SizedBox(height: 16),
                    ...act.highlights.map((item) => _buildListItem(item, Icons.brightness_1, figmaBurgundy, iconSize: 8)),
                    const SizedBox(height: 32),
                  ],

                  // 6. DYNAMIC DESCRIPTION
                  _buildSectionTitle('Full Description'),
                  const SizedBox(height: 12),
                  Text(
                    act.description,
                    style: TextStyle(fontSize: 15, height: 1.6, color: Colors.grey[800]),
                  ),
                  const SizedBox(height: 32),

                  // 7. DYNAMIC REVIEWS
                  if (act.reviews.isNotEmpty) ...[
                    _buildSectionTitle('Customer Reviews'),
                    const SizedBox(height: 16),
                    ...act.reviews.map((review) => _buildReviewCard(review)),
                  ],

                  const SizedBox(height: 50), // Bottom Padding
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- BUILDER METHODS ---

  Widget _buildSliverHeader(Activity act) {
    return SliverAppBar(
      expandedHeight: 350,
      pinned: true,
      backgroundColor: figmaNavy,
      leading: const BackButton(color: Colors.white),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              act.imagePath.isNotEmpty ? act.imagePath : 'https://via.placeholder.com/400',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: Colors.grey[300]),
            ),
            // Bottom Gradient for readability
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                ),
              ),
            ),
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Text(
                act.title,
                style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickInfoRow(Activity act) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _infoChip(Icons.timer_outlined, act.duration),
        _infoChip(Icons.star, act.rating.toString(), iconColor: figmaBurgundy),
        _infoChip(Icons.confirmation_number_outlined, 'Mobile Ticket'),
      ],
    );
  }

  Widget _infoChip(IconData icon, String text, {Color iconColor = Colors.blueGrey}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: figmaLightBlue, borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          Icon(icon, size: 16, color: iconColor),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildBookingRow(Activity act) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('From', style: TextStyle(color: Colors.grey, fontSize: 13)),
              Text(act.price, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: figmaNavy)),
            ],
          ),
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: figmaNavy,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('Check Availability', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: figmaNavy),
    );
  }

  Widget _buildListItem(String text, IconData icon, Color color, {double iconSize = 18}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, color: color, size: iconSize),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14, color: Colors.black87))),
        ],
      ),
    );
  }

  Widget _buildReviewCard(Review review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: figmaLightBlue),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(review.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(review.date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 6),
          Row(children: List.generate(5, (index) => Icon(Icons.star, size: 14, color: index < review.rating ? figmaBurgundy : Colors.grey[300]))),
          const SizedBox(height: 10),
          Text(review.comment, style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }
}