import 'package:flutter/material.dart';
import '../../widgets/main_layout.dart';
import '../discover/discover_page.dart';
import '../../services/video_picker_service.dart';
import '../../services/food_request_service.dart';
import '../processing/processing_page.dart';
import '../preview/video_preview_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  bool _isUploading = false;

  // Slider Data
  final List<Map<String, dynamic>> navigationLinks = [
    {
      'icon': Icons.local_fire_department_rounded,
      'label': 'Trending',
      'color': Colors.orange,
    },
    {
      'icon': Icons.auto_awesome_mosaic_rounded,
      'label': 'Cuisines',
      'color': Colors.blue,
    },
    {'icon': Icons.stars_rounded, 'label': 'Top Chefs', 'color': Colors.purple},
  ];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: _currentIndex,
      isUploading: _isUploading,
      onNavTap: (index) => setState(() => _currentIndex = index),
      onFabPressed: _pickAndUploadVideo,
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildHomeContent(),
          const DiscoverPage(),
          const Center(child: Text("Requests Page Placeholder")),
          const Center(child: Text("Settings Page Placeholder")),
        ],
      ),
    );
  }

  // --- HOME CONTENT (TAB 0) ---
  Widget _buildHomeContent() {
    return ListView(
      padding: const EdgeInsets.only(top: 20, bottom: 120),
      children: [
        // 1. HERO CARD
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _heroCard(),
        ),

        const SizedBox(height: 32),

        // 2. EXPLORE SLIDER
        _quickLinksSlider(),

        const SizedBox(height: 40),

        // 3. HOW IT WORKS
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _sectionHeader("How it works"),
              const SizedBox(height: 16),
              _howItWorksBox(),
            ],
          ),
        ),

        const SizedBox(height: 40),

        // 4. ACTIVE REQUESTS
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _sectionHeader("Your active cravings"),
              const SizedBox(height: 16),
              _activeRequestsList(),
            ],
          ),
        ),
      ],
    );
  }

  // --- UI COMPONENTS ---

  Widget _heroCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?q=80&w=1000&auto=format&fit=crop',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.black.withOpacity(0.85),
              Colors.black.withOpacity(0.2),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _aiBadge(),
            const SizedBox(height: 20),
            const Text(
              "Turn your favorite\nfood videos into reality.",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Upload a clip and let top chefs bid to cook that exact dish for you.",
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: _isUploading ? null : _pickAndUploadVideo,
              icon: const Icon(Icons.upload, size: 18),
              label: const Text("Upload Video"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFACC15),
                foregroundColor: Colors.black,
                elevation: 0,
                minimumSize: const Size(160, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quickLinksSlider() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            "Explore",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: navigationLinks.length,
            itemBuilder: (context, index) {
              final item = navigationLinks[index];
              return Container(
                width: 90,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        color: (item['color'] as Color).withOpacity(0.08),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: (item['color'] as Color).withOpacity(0.15),
                        ),
                      ),
                      child: Icon(item['icon'], color: item['color'], size: 28),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item['label'],
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF475569),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _howItWorksBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        children: [
          _stepperRow(
            Icons.video_library_outlined,
            "Share a Video",
            "TikTok, Reels, or gallery",
            true,
          ),
          _stepperRow(
            Icons.psychology_outlined,
            "AI Extraction",
            "We pull ingredients & steps",
            true,
          ),
          _stepperRow(
            Icons.restaurant_outlined,
            "Get Chef Bids",
            "Pick the best price and chef",
            false,
          ),
        ],
      ),
    );
  }

  Widget _activeRequestsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _statusCard(
          "Smash Burger from TikTok",
          "3 Bids received",
          const Color(0xFFF97316),
        ),
        const SizedBox(height: 12),
        _statusCard(
          "Creamy Garlic Pasta",
          "Chef is cooking...",
          const Color(0xFF22C55E),
        ),
      ],
    );
  }

  // --- HELPERS ---

  Widget _statusCard(String title, String status, Color color) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.restaurant_menu_rounded,
            color: Color(0xFFCBD5E1),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        subtitle: UnconstrainedBox(
          alignment: Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.only(top: 6),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: Color(0xFFCBD5E1),
        ),
      ),
    );
  }

  Widget _stepperRow(
    IconData icon,
    String title,
    String subtitle,
    bool showLine,
  ) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: Color(0xFFFFF7ED),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: const Color(0xFFF97316), size: 20),
              ),
              if (showLine)
                Expanded(
                  child: Container(
                    width: 1.5,
                    color: const Color(0xFFF1F5F9),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 13,
                  ),
                ),
                if (showLine) const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _aiBadge() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: const Color(0xFFEAB308).withOpacity(0.2),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: const Color(0xFFEAB308), width: 0.5),
    ),
    child: const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.auto_awesome, color: Color(0xFFEAB308), size: 12),
        SizedBox(width: 4),
        Text(
          "AI-Powered",
          style: TextStyle(
            color: Color(0xFFEAB308),
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
  Widget _sectionHeader(String title) => Text(
    title,
    style: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: Color(0xFF1A1A1A),
    ),
  );

  // --- VIDEO PICKER LOGIC ---
  Future<void> _pickAndUploadVideo() async {
    try {
      final pickedVideo = await VideoPickerService.pickVideo();
      if (pickedVideo == null || !mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VideoPreviewPage(
            videoBytes: pickedVideo.bytes,
            filePath: pickedVideo.filePath,
            fileName: pickedVideo.fileName,
            onConfirm: () async {
              Navigator.pop(context);
              setState(() => _isUploading = true);
              final requestId = await FoodRequestService.uploadVideo(
                videoBytes: pickedVideo.bytes!,
                fileName: pickedVideo.fileName,
              );
              if (!mounted) return;
              setState(() => _isUploading = false);
              if (requestId != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProcessingPage(requestId: requestId),
                  ),
                );
              }
            },
          ),
        ),
      );
    } catch (e) {
      debugPrint('Error: $e');
    }
  }
}
