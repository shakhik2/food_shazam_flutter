import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class MainLayout extends StatelessWidget {
  final Widget body;
  final int currentIndex;
  final Function(int) onNavTap;
  final VoidCallback onFabPressed;
  final bool isUploading;

  const MainLayout({
    super.key,
    required this.body,
    required this.currentIndex,
    required this.onNavTap,
    required this.onFabPressed,
    this.isUploading = false,
  });

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    final AuthService auth = AuthService();

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.white,
      extendBody: true,
      drawer: _buildDrawer(context, auth),
      appBar: _buildAppBar(scaffoldKey),
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildCenterFab(),
      body: body,
    );
  }

  PreferredSizeWidget _buildAppBar(GlobalKey<ScaffoldState> key) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(
          Icons.menu_open_rounded,
          color: Colors.black,
          size: 28,
        ),
        onPressed: () => key.currentState?.openDrawer(),
      ),
      title: const Text(
        'Food Shazam',
        style: TextStyle(
          color: Color(0xFF1A1A1A),
          fontWeight: FontWeight.w900,
          fontSize: 22,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context, AuthService auth) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDrawerHeader(auth),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
            child: Text(
              "EXPLORE",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: Colors.grey,
              ),
            ),
          ),
          _drawerTile(
            Icons.local_fire_department_rounded,
            'Trending',
            color: Colors.orange,
            onTap: () {
              Navigator.pop(context);
              onNavTap(0);
            },
          ),
          _drawerTile(
            Icons.auto_awesome_mosaic_rounded,
            'Cuisines',
            color: Colors.blue,
            onTap: () {
              Navigator.pop(context);
              onNavTap(1);
            },
          ),
          _drawerTile(
            Icons.stars_rounded,
            'Top Chefs',
            color: Colors.purple,
            onTap: () {
              Navigator.pop(context);
              onNavTap(1);
            },
          ),
          const Divider(indent: 20, endIndent: 20, height: 40),
          _drawerTile(
            Icons.history_rounded,
            "My Orders",
            onTap: () {
              Navigator.pop(context);
              onNavTap(2);
            },
          ),
          _drawerTile(
            Icons.account_balance_wallet_outlined,
            "Wallet",
            color: Colors.green,
            onTap: () {
              Navigator.pop(context);
              onNavTap(4);
            },
          ),

          const Spacer(),
          _drawerTile(
            Icons.logout_rounded,
            "Logout",
            isDestructive: true,
            onTap: () async {
              await auth.logout();
              Navigator.of(context).pushReplacementNamed('/login');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader(AuthService auth) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 30),
      color: const Color(0xFFF8FAFC),
      child: FutureBuilder<String?>(
        future: auth.getUserName(),
        builder: (context, snapshot) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 35,
                backgroundColor: Color(0xFFFACC15),
                child: Icon(
                  Icons.person_rounded,
                  size: 40,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Welcome back,",
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
              Text(
                snapshot.data ?? "Guest User",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _drawerTile(
    IconData icon,
    String title, {
    bool isDestructive = false,
    Color? color,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? Colors.red : (color ?? const Color(0xFF0F172A)),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive ? Colors.red : const Color(0xFF0F172A),
          fontWeight: FontWeight.w600,
        ),
      ),
      onTap: onTap,
    );
  }

  Widget _buildCenterFab() => Container(
    height: 68,
    width: 68,
    margin: const EdgeInsets.only(top: 14),
    child: FloatingActionButton(
      onPressed: isUploading ? null : onFabPressed,
      backgroundColor: const Color(0xFFFBBF24),
      shape: const CircleBorder(),
      child: isUploading
          ? const CircularProgressIndicator(color: Colors.black)
          : const Icon(Icons.add_rounded, color: Colors.black, size: 36),
    ),
  );

  Widget _buildBottomNav() => BottomAppBar(
    height: 85,
    notchMargin: 12,
    color: const Color(0xFFF8FAFC),
    shape: const CircularNotchedRectangle(),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _navItem(Icons.home_filled, "Home", 0),
        _navItem(Icons.search_rounded, "Discover", 1),
        const SizedBox(width: 48),
        _navItem(Icons.receipt_long_rounded, "Requests", 2),
        _navItem(Icons.settings_outlined, "Settings", 3),
      ],
    ),
  );

  Widget _navItem(IconData icon, String label, int index) {
    bool active = currentIndex == index;
    return InkWell(
      onTap: () => onNavTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: active ? Colors.black : Colors.grey, size: 26),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: active ? Colors.black : Colors.grey,
              fontWeight: active ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
