import 'dart:ui';
import 'package:flutter/material.dart';

import '../screens/dashboard_screen.dart';
import '../screens/assets_screen.dart';
import '../screens/scan_screen.dart';
import '../screens/reports_screen.dart';
import '../screens/profile_screen.dart';

class CyberNavbar extends StatefulWidget {
  final int currentIndex;

  const CyberNavbar({super.key, required this.currentIndex});

  @override
  State<CyberNavbar> createState() => _CyberNavbarState();
}

class _CyberNavbarState extends State<CyberNavbar>
    with SingleTickerProviderStateMixin {
  late int selectedIndex;

  late AnimationController radarController;

  @override
  void initState() {
    super.initState();

    selectedIndex = widget.currentIndex;

    radarController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    radarController.dispose();
    super.dispose();
  }

  void navigate(int index) {
    if (index == selectedIndex) return;

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    }

    if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AssetsScreen()),
      );
    }

    if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ScanScreen(
            assetId: "demo",
            assetName: "Production Server",
            assetType: "Server",
            operatingSystem: "Ubuntu 22.04",
            softwareVersion: "NGINX 1.24.0",
            ports: "22,80,443",
          ),
        ),
      );
    }

    if (index == 3) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ReportsScreen()),
      );
    }

    if (index == 4) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ProfileScreen()),
      );
    }
  }

  Widget navItem(IconData icon, String label, int index) {
    bool isActive = selectedIndex == index;

    return GestureDetector(
      onTap: () => navigate(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? const Color(0xFF00D1FF) : Colors.white54,
            size: 28,
          ),

          const SizedBox(height: 6),

          Text(
            label,
            style: TextStyle(
              color: isActive ? const Color(0xFF00D1FF) : Colors.white54,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget scanButton() {
    bool isActive = selectedIndex == 2;

    return GestureDetector(
      onTap: () => navigate(2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: radarController,
            builder: (context, child) {
              return Transform.rotate(
                angle: radarController.value * 6.28,
                child: Icon(
                  Icons.radar,
                  size: 36,
                  color: isActive ? const Color(0xFF00D1FF) : Colors.white54,
                ),
              );
            },
          ),

          const SizedBox(height: 6),

          Text(
            "Scan",
            style: TextStyle(
              color: isActive ? const Color(0xFF00D1FF) : Colors.white54,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),

        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

          child: Container(
            height: 90,

            decoration: BoxDecoration(
              color: const Color(0xFF0F1A2E).withOpacity(0.85),

              borderRadius: BorderRadius.circular(40),

              border: Border.all(
                color: const Color(0xFF2979FF).withOpacity(0.4),
              ),

              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2979FF).withOpacity(0.25),
                  blurRadius: 20,
                  spreadRadius: 1,
                ),
              ],
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                navItem(Icons.shield_outlined, "Home", 0),

                navItem(Icons.storage_outlined, "Assets", 1),

                scanButton(),

                navItem(Icons.description_outlined, "Reports", 3),

                navItem(Icons.person_outline, "Profile", 4),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
