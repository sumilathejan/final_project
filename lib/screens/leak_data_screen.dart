import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LeakDataScreen extends StatefulWidget {
  const LeakDataScreen({super.key});

  @override
  State<LeakDataScreen> createState() => _LeakDataScreenState();
}

class _LeakDataScreenState extends State<LeakDataScreen> {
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
        backgroundColor: Color(0xFF071021),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final score = scanData?['riskScore'] ?? 0;

    final severity = scanData?['severity'] ?? "LOW";

    final emails = scanData?['emailsExposed'] ?? 0;

    final passwords = scanData?['passwordsExposed'] ?? 0;

    final phones = scanData?['phonesExposed'] ?? 0;

    final recommendation = scanData?['recommendation'] ?? "";

    final exposure = scanData?['exposure'] ?? "Secure";

    final assetName = scanData?['assetName'] ?? "";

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
              padding: const EdgeInsets.all(20),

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
                        children: [
                          const Icon(Icons.notifications, color: Colors.white),

                          Positioned(
                            right: 0,
                            child: Container(
                              width: 8,
                              height: 8,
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

                  const SizedBox(height: 22),

                  /// TITLE
                  Text(
                    assetName.isEmpty
                        ? "Leak Data"
                        : "$assetName Leak Analysis",

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(exposure, style: const TextStyle(color: Colors.grey)),

                  const SizedBox(height: 20),

                  /// SUMMARY CARDS
                  Row(
                    children: [
                      Expanded(
                        child: statCard(
                          Icons.shield,
                          Colors.red,
                          "$score",
                          "AI Risk Score",
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: statCard(
                          Icons.warning,
                          Colors.orange,
                          severity,
                          "Severity Level",
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: statCard(
                          Icons.storage,
                          Colors.blue,
                          "${emails + passwords + phones}",
                          "Records Found",
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// SECTION
                  Row(
                    children: [
                      const Text(
                        "Detected Leak Data",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      OutlinedButton.icon(
                        icon: const Icon(
                          Icons.download,
                          color: Colors.white,
                          size: 18,
                        ),

                        label: const Text(
                          "Export",
                          style: TextStyle(color: Colors.white),
                        ),

                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.blue),
                        ),

                        onPressed: () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  /// EMAILS
                  dataCard(
                    Icons.email,
                    Colors.blue,
                    "Emails Exposed",
                    severity,
                    Colors.red,
                    "Compromised emails linked to your organization were detected.",
                    "$emails",
                  ),

                  /// PASSWORDS
                  dataCard(
                    Icons.lock,
                    Colors.red,
                    "Passwords Exposed",
                    severity,
                    Colors.orange,
                    "Password leak detected from AI breach analysis.",
                    "$passwords",
                  ),

                  /// PHONES
                  dataCard(
                    Icons.phone,
                    Colors.green,
                    "Phone Numbers",
                    "MEDIUM",
                    Colors.orange,
                    "Phone records associated with users were found.",
                    "$phones",
                  ),

                  /// NETWORK EXPOSURE
                  dataCard(
                    Icons.public,
                    Colors.purple,
                    "Network Exposure",
                    severity,
                    Colors.red,
                    exposure,
                    "$score",
                  ),

                  const SizedBox(height: 20),

                  /// AI INFO CARD
                  glassCard(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              const Text(
                                "AI Security Recommendation",

                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                recommendation,

                                style: const TextStyle(
                                  color: Colors.grey,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 10),

                        const Icon(
                          Icons.warning_amber_rounded,
                          size: 60,
                          color: Colors.red,
                        ),
                      ],
                    ),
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

  /// STAT CARD
  Widget statCard(IconData icon, Color color, String value, String label) {
    return glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(icon, color: color),

          const SizedBox(height: 8),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  /// DATA CARD
  Widget dataCard(
    IconData icon,
    Color color,
    String title,
    String risk,
    Color riskColor,
    String description,
    String records,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),

      child: glassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Container(
                  padding: const EdgeInsets.all(12),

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
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),

                            decoration: BoxDecoration(
                              color: riskColor.withOpacity(.2),

                              borderRadius: BorderRadius.circular(20),
                            ),

                            child: Text(
                              risk,
                              style: TextStyle(
                                color: riskColor,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      Text(
                        description,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                const Text(
                  "AI Detected Records",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),

                Row(
                  children: [
                    Text(
                      records,
                      style: TextStyle(
                        color: riskColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(width: 6),

                    const Text(
                      "records",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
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
}
