import 'package:flutter/material.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      // Padding bottom 120 ensures content isn't hidden by the floating button
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 120),
      children: [
        const Text(
          "Discover Cuisines",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Find top chefs specialized in your favorite dishes",
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),

        const SizedBox(height: 24),

        // --- SEARCH BAR ---
        _searchBar(),

        const SizedBox(height: 32),

        // --- CATEGORIES ---
        _categoryCard(
          "Italian",
          "320+ Chefs",
          Colors.redAccent,
          Icons.restaurant,
        ),
        _categoryCard(
          "Japanese",
          "150+ Chefs",
          Colors.orange,
          Icons.set_meal_rounded,
        ),
        _categoryCard(
          "Mexican",
          "92 Chefs",
          Colors.green,
          Icons.local_fire_department_rounded,
        ),
        _categoryCard(
          "French",
          "45 Chefs",
          Colors.blueAccent,
          Icons.bakery_dining_rounded,
        ),
        _categoryCard(
          "Thai",
          "78 Chefs",
          Colors.purple,
          Icons.ramen_dining_rounded,
        ),
      ],
    );
  }

  Widget _searchBar() {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Search dishes, ingredients, or chefs...",
          hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: Color(0xFF64748B)),
          filled: true,
          fillColor: const Color(0xFFF8FAFC),
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.grey[200]!),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.grey[100]!),
          ),
        ),
      ),
    );
  }

  Widget _categoryCard(String name, String count, Color color, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                    color: Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  count,
                  style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: Color(0xFFCBD5E1),
          ),
        ],
      ),
    );
  }
}
