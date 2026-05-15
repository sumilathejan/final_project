import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LeakInvestigationScreen extends StatefulWidget {
  const LeakInvestigationScreen({super.key});

  @override
  State<LeakInvestigationScreen> createState() =>
      _LeakInvestigationScreenState();
}

class _LeakInvestigationScreenState extends State<LeakInvestigationScreen> {
  Map<String, dynamic>? scanData;

  bool loading = true;

  @override
  void initState() {
    super.initState();

    loadScan();
  }

  Future<void> loadScan() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('scan_results')
        .orderBy('timestamp', descending: true)
        .limit(1)
        .get();

    if (snapshot.docs.isNotEmpty) {
      setState(() {
        scanData = snapshot.docs.first.data();

        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        backgroundColor: Color(0xFF061321),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final severity = scanData?['severity'] ?? "LOW";

    final emails = scanData?['emailsExposed'] ?? 0;

    final passwords = scanData?['passwordsExposed'] ?? 0;

    final phones = scanData?['phonesExposed'] ?? 0;

    final exposure = scanData?['exposure'] ?? "Secure";

    final recommendation = scanData?['recommendation'] ?? "";

    final riskScore = scanData?['riskScore'] ?? 0;

    final assetName = scanData?['assetName'] ?? "";

    return Scaffold(
      backgroundColor: const Color(0xFF061321),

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
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },

                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Image.asset("assets/images/logo1.png", height: 32),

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
                              height: 8,
                              width: 8,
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

                  const SizedBox(height: 28),

                  /// TITLE
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              assetName.isEmpty
                                  ? "Leak Investigation"
                                  : "$assetName Investigation",

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 4),

                            const Text(
                              "Detailed AI analysis of detected leak risks.",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 12),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(.15),

                          borderRadius: BorderRadius.circular(20),

                          border: Border.all(color: Colors.red.withOpacity(.5)),
                        ),

                        child: Row(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            const Icon(
                              Icons.shield,
                              color: Colors.red,
                              size: 14,
                            ),

                            const SizedBox(width: 6),

                            Text(
                              severity,
                              style: const TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  /// MAIN CARD
                  glassCard(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),

                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(.15),

                            shape: BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons.email,
                            color: Colors.blue,
                            size: 32,
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              infoRow("Data Type", "Emails + Passwords"),

                              infoRow(
                                "Records Found",
                                "${emails + passwords + phones}",
                                color: Colors.red,
                              ),

                              infoRow(
                                "Risk Level",
                                severity,
                                color: Colors.red,
                              ),

                              infoRow(
                                "Risk Score",
                                "$riskScore /100",
                                color: Colors.orange,
                              ),

                              const SizedBox(height: 10),

                              Wrap(
                                spacing: 20,
                                runSpacing: 6,

                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,

                                    children: [
                                      const Icon(
                                        Icons.calendar_today,
                                        size: 14,
                                        color: Colors.grey,
                                      ),

                                      const SizedBox(width: 6),

                                      Text(
                                        scanData?['timestamp']
                                                ?.toDate()
                                                .toString() ??
                                            "",

                                        style: const TextStyle(
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),

                                  Row(
                                    mainAxisSize: MainAxisSize.min,

                                    children: [
                                      const Icon(
                                        Icons.language,
                                        size: 14,
                                        color: Colors.grey,
                                      ),

                                      const SizedBox(width: 6),

                                      Text(
                                        exposure,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// AFFECTED SYSTEMS
                  sectionTitle("Affected Systems"),

                  systemCard(
                    Icons.storage,
                    Colors.blue,
                    "Customer Database",
                    "Email leak detected in database systems.",
                    severity,
                    Colors.red,
                  ),

                  systemCard(
                    Icons.storage,
                    Colors.green,
                    "Authentication Server",
                    "Password leak detected from login systems.",
                    severity,
                    Colors.orange,
                  ),

                  const SizedBox(height: 20),

                  /// LEAK SOURCES
                  sectionTitle("Possible Leak Sources"),

                  systemCard(
                    Icons.public,
                    Colors.red,
                    "Public Network Exposure",
                    exposure,
                    severity,
                    Colors.red,
                  ),

                  systemCard(
                    Icons.lock,
                    Colors.orange,
                    "Weak Security Configuration",
                    recommendation,
                    severity,
                    Colors.orange,
                  ),

                  const SizedBox(height: 20),

                  /// AI SUMMARY
                  sectionTitle("AI Analysis Summary"),

                  glassCard(
                    child: Column(
                      children: [
                        summaryItem(
                          "$emails exposed emails detected by AI models.",
                        ),

                        summaryItem(
                          "$passwords password records potentially compromised.",
                        ),

                        summaryItem(
                          "$phones phone records linked with breach analysis.",
                        ),

                        summaryItem(recommendation),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// BUTTONS
                  ElevatedButton.icon(
                    icon: const Icon(Icons.security),

                    label: const Text("View Recommendations"),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E4FFF),

                      minimumSize: const Size(double.infinity, 52),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    onPressed: () {},
                  ),

                  const SizedBox(height: 10),

                  OutlinedButton.icon(
                    icon: const Icon(Icons.download, color: Colors.white),

                    label: const Text(
                      "Export Investigation Report",
                      style: TextStyle(color: Colors.white),
                    ),

                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.blue),

                      minimumSize: const Size(double.infinity, 52),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    onPressed: () {},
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

            color: const Color(0xFF0E1A2E).withOpacity(.9),

            border: Border.all(color: Colors.white24),
          ),

          child: child,
        ),
      ),
    );
  }

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),

      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget infoRow(String label, String value, {Color color = Colors.white}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),

          Text(
            value,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget systemCard(
    IconData icon,
    Color color,
    String title,
    String description,
    String risk,
    Color riskColor,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),

      child: glassCard(
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(
                color: color.withOpacity(.15),

                shape: BoxShape.circle,
              ),

              child: Icon(icon, color: color),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(description, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),

              decoration: BoxDecoration(
                color: riskColor.withOpacity(.2),

                borderRadius: BorderRadius.circular(20),
              ),

              child: Text(
                risk,
                style: TextStyle(color: riskColor, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(width: 6),

            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget summaryItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),

      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.blue, size: 18),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
