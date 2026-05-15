import 'dart:ui';
import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071021),
      body: Stack(
        children: [
          /// BACKGROUND
          Positioned.fill(
            child: Image.asset("assets/images/bg.png", fit: BoxFit.cover),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// HEADER
                  Row(
                    children: [
                      const Icon(Icons.arrow_back, color: Colors.white),
                      const SizedBox(width: 10),
                      Image.asset("assets/images/logo1.png", height: 34),
                      const SizedBox(width: 8),
                      const Text(
                        "CyberGuard AI",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Stack(
                        children: const [
                          Icon(Icons.notifications, color: Colors.white),
                          Positioned(
                            right: 0,
                            child: CircleAvatar(
                              radius: 4,
                              backgroundColor: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    "Security Notifications",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Real-time alerts from AI security monitoring.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  /// TIMELINE ALERTS
                  notificationItem(
                    icon: Icons.person,
                    color: Colors.red,
                    title: "Unauthorized login\nattempt detected",
                    description:
                        "Multiple failed login attempts from unknown IP address.",
                    time: "10:42 AM",
                    level: "HIGH RISK",
                    levelColor: Colors.red,
                  ),

                  notificationItem(
                    icon: Icons.storage,
                    color: Colors.red,
                    title: "Database exposure\ndetected",
                    description:
                        "Customer database accessible from external network.",
                    time: "09:15 AM",
                    level: "CRITICAL",
                    levelColor: Colors.red,
                  ),

                  notificationItem(
                    icon: Icons.shield,
                    color: Colors.orange,
                    title: "Critical vulnerability\ndetected",
                    description:
                        "NGINX version vulnerable to CVE-2023 exploit.",
                    time: "Yesterday",
                    level: "HIGH",
                    levelColor: Colors.orange,
                  ),

                  notificationItem(
                    icon: Icons.upload_file,
                    color: Colors.amber,
                    title: "Suspicious data export\ndetected",
                    description: "Unusual large data export activity detected.",
                    time: "Yesterday",
                    level: "MEDIUM",
                    levelColor: Colors.amber,
                  ),

                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// =============================
  /// NOTIFICATION ITEM
  /// =============================

  Widget notificationItem({
    required IconData icon,
    required Color color,
    required String title,
    required String description,
    required String time,
    required String level,
    required Color levelColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 26),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TIMELINE
          Column(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(shape: BoxShape.circle, color: color),
              ),
              Container(width: 2, height: 220, color: Colors.white12),
            ],
          ),

          const SizedBox(width: 16),

          /// ALERT CARD
          Expanded(
            child: glassCard(
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// ICON
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: color.withOpacity(.15),
                        ),
                        child: Icon(icon, color: color, size: 28),
                      ),

                      const SizedBox(width: 16),

                      /// TEXT
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              description,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            time,
                            style: const TextStyle(color: Colors.grey),
                          ),

                          const SizedBox(height: 8),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: levelColor),
                            ),
                            child: Text(
                              level,
                              style: TextStyle(color: levelColor),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  /// ACTION BUTTONS
                  Row(
                    children: [
                      Expanded(
                        child: actionButton(Icons.check_circle, "Mark as Read"),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: actionButton(
                          Icons.arrow_forward,
                          "View Details",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// BUTTON
  Widget actionButton(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blueAccent),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: Colors.blueAccent),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(color: Colors.blueAccent)),
        ],
      ),
    );
  }

  /// GLASS CARD
  Widget glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: const Color(0xFF0E1A2E).withOpacity(.9),
            border: Border.all(color: Colors.white24),
          ),
          child: child,
        ),
      ),
    );
  }
}
