import 'dart:ui';
import 'dart:async';
import 'package:flutter/material.dart';

import '../services/api_service.dart';

import 'security_recommendations_screen.dart';
import 'leak_data_screen.dart';
import 'reports_screen.dart';

class AssetDetailsScreen extends StatelessWidget {
  const AssetDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081120),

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
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),

                      Image.asset("assets/images/logo1.png", height: 36),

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
                        children: [
                          const Icon(Icons.notifications, color: Colors.white),

                          Positioned(
                            right: 0,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// ASSET HEADER
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.blue.withOpacity(.15),
                        ),

                        child: const Icon(
                          Icons.storage,
                          color: Colors.blue,
                          size: 36,
                        ),
                      ),

                      const SizedBox(width: 16),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    "Production Server 01",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),

                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(.2),

                                    borderRadius: BorderRadius.circular(20),
                                  ),

                                  child: const Text(
                                    "High Risk",
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 8),

                            const Row(
                              children: [
                                Icon(Icons.dns, size: 16, color: Colors.blue),

                                SizedBox(width: 6),

                                Text(
                                  "Server",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),

                            const SizedBox(height: 4),

                            const Row(
                              children: [
                                Icon(
                                  Icons.memory,
                                  size: 16,
                                  color: Colors.blue,
                                ),

                                SizedBox(width: 6),

                                Text(
                                  "Ubuntu 22.04 LTS",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),

                            const SizedBox(height: 4),

                            const Row(
                              children: [
                                Icon(
                                  Icons.calendar_today,
                                  size: 16,
                                  color: Colors.blue,
                                ),

                                SizedBox(width: 6),

                                Text(
                                  "Last Scan: May 18, 2025",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// ASSET INFO
                  glassCard(
                    child: Column(
                      children: [
                        sectionTitle(Icons.info, "Asset Information"),

                        infoRow("Asset Type", "Server"),

                        infoRow("Operating System", "Ubuntu 22.04 LTS"),

                        infoRow("Software Version", "NGINX 1.24.0"),

                        infoRow("Open Ports", "22, 80, 443, 8080"),

                        infoRow("Data Sensitivity", "High", color: Colors.red),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// SECURITY STATUS
                  glassCard(
                    child: Column(
                      children: [
                        sectionTitle(Icons.security, "Security Status"),

                        statusRow("Firewall", "Enabled", Colors.green),

                        statusRow("Encryption", "Enabled", Colors.green),

                        statusRow("External Access", "Limited", Colors.orange),

                        statusRow(
                          "Authentication",
                          "Strong (MFA)",
                          Colors.green,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// SCAN BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2962FF),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),

                      icon: const Icon(Icons.radar),

                      label: const Text(
                        "Run Security Scan",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      onPressed: () => startScan(context),
                    ),
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// GLASS CARD
  Widget glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),

      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

        child: Container(
          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),

            color: const Color(0xFF0F1A2E).withOpacity(.9),

            border: Border.all(color: Colors.white24),
          ),

          child: child,
        ),
      ),
    );
  }

  /// SECTION TITLE
  Widget sectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: Colors.blueAccent),

        const SizedBox(width: 8),

        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  /// INFO ROW
  Widget infoRow(String title, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),

      child: Row(
        children: [
          Expanded(
            child: Text(title, style: const TextStyle(color: Colors.grey)),
          ),

          Text(
            value,
            style: TextStyle(
              color: color ?? Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// STATUS ROW
  Widget statusRow(String title, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),

      child: Row(
        children: [
          Expanded(
            child: Text(title, style: const TextStyle(color: Colors.grey)),
          ),

          Text(
            value,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  /// ==========================================
  /// AI SECURITY SCAN
  /// ==========================================

  Future<void> startScan(BuildContext context) async {
    /// LOADING
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return const Center(
          child: CircularProgressIndicator(color: Colors.blue),
        );
      },
    );

    try {
      // ======================================
      // MODEL 1 — INTRUSION
      // ======================================

      final intrusionResult = await ApiService.predictIntrusion(
        duration: 40,
        srcBytes: 9000,
        dstBytes: 4000,
        count: 20,
      );

      // ======================================
      // MODEL 2 — BREACH
      // ======================================

      final breachResult = await ApiService.predictBreach(
        sector: "Technology",
        method: "Hacking",
      );

      // ======================================
      // MODEL 3 — CVE
      // ======================================

      final cveResult = await ApiService.predictCVE(
        description: "Critical nginx vulnerability allowing remote attacks",

        score: 9.8,
      );

      Navigator.pop(context);

      // ======================================
      // RESULTS DIALOG
      // ======================================

      showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            backgroundColor: const Color(0xFF0F1A2E),

            title: const Text(
              "AI Security Scan Complete",
              style: TextStyle(color: Colors.white),
            ),

            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    "Intrusion Result: $intrusionResult",

                    style: const TextStyle(color: Colors.white),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "Leak Risk: $breachResult",

                    style: const TextStyle(color: Colors.white),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "CVE Prediction: ${cveResult['prediction']}",

                    style: const TextStyle(color: Colors.white),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "Severity: ${cveResult['severity']}",

                    style: const TextStyle(color: Colors.orange),
                  ),
                ],
              ),
            ),

            actions: [
              /// RECOMMENDATIONS
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SecurityRecommendationsScreen(),
                    ),
                  );
                },

                child: const Text("Recommendations"),
              ),

              /// LEAK DATA
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LeakDataScreen()),
                  );
                },

                child: const Text("Leak Data"),
              ),

              /// REPORTS
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ReportsScreen()),
                  );
                },

                child: const Text("Reports"),
              ),
            ],
          );
        },
      );
    } catch (e) {
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text("Scan Failed: $e")),
      );
    }
  }
}
