import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BreachAnalysisScreen extends StatefulWidget {
  const BreachAnalysisScreen({super.key});

  @override
  State<BreachAnalysisScreen> createState() => _BreachAnalysisScreenState();
}

class _BreachAnalysisScreenState extends State<BreachAnalysisScreen> {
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

    final risk = scanData?['breachRisk'] ?? "LOW";

    final score = scanData?['riskScore'] ?? 0;

    final recommendation = scanData?['recommendation'] ?? "";

    final exposure = scanData?['exposure'] ?? "Secure";

    final intrusion = scanData?['intrusion'] ?? "SAFE";

    final emails = scanData?['emailsExposed'] ?? 0;

    final passwords = scanData?['passwordsExposed'] ?? 0;

    final phones = scanData?['phonesExposed'] ?? 0;

    final assetName = scanData?['assetName'] ?? "Unknown Asset";

    return Scaffold(
      backgroundColor: const Color(0xFF071021),

      body: Stack(
        children: [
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

                  const SizedBox(height: 25),

                  /// TITLE
                  Text(
                    assetName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Text(
                        "AI Breach Analysis",
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),

                      const Spacer(),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),

                        decoration: BoxDecoration(
                          color: risk == "HIGH"
                              ? Colors.red.withOpacity(.2)
                              : Colors.orange.withOpacity(.2),

                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Text(
                          risk,
                          style: TextStyle(
                            color: risk == "HIGH" ? Colors.red : Colors.orange,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Text(
                    scanData?['timestamp']?.toDate().toString() ?? "",
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  /// RISK SCORE CARD
                  glassCard(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              const Text(
                                "Risk Score",
                                style: TextStyle(color: Colors.grey),
                              ),

                              const SizedBox(height: 8),

                              Row(
                                children: [
                                  Text(
                                    "$score",
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontSize: 42,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const Text(
                                    "/100",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              Text(
                                exposure,
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          width: 110,
                          height: 110,

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            boxShadow: [
                              BoxShadow(
                                color: Colors.red.withOpacity(.7),
                                blurRadius: 40,
                                spreadRadius: 6,
                              ),
                            ],
                          ),

                          child: const Icon(
                            Icons.security,
                            color: Colors.red,
                            size: 70,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// DATA TYPES
                  const Text(
                    "Detected Data Exposure",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),

                  GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.2,

                    children: [
                      dataCard(Icons.email, Colors.blue, "Emails", "$emails"),

                      dataCard(
                        Icons.lock,
                        Colors.red,
                        "Passwords",
                        "$passwords",
                      ),

                      dataCard(Icons.phone, Colors.green, "Phones", "$phones"),

                      dataCard(
                        Icons.warning,
                        Colors.orange,
                        "Intrusion",
                        intrusion,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// AI ANALYSIS
                  glassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          "AI Security Analysis",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 14),

                        aiItem(intrusion),

                        aiItem(exposure),

                        aiItem(recommendation),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// ACTIONS
                  glassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          "AI Recommendations",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 14),

                        action(recommendation),

                        const SizedBox(height: 10),

                        action("Restrict public network access"),

                        const SizedBox(height: 10),

                        action("Enable MFA authentication"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// BUTTONS
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.download),

                          label: const Text("Download Report"),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2962FF),

                            padding: const EdgeInsets.symmetric(vertical: 14),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          onPressed: () {},
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.refresh, color: Colors.white),

                          label: const Text(
                            "Scan Again",
                            style: TextStyle(color: Colors.white),
                          ),

                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.blue),

                            padding: const EdgeInsets.symmetric(vertical: 14),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ],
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

  /// GLASS CARD
  Widget glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),

      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

        child: Container(
          padding: const EdgeInsets.all(18),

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

  Widget dataCard(IconData icon, Color color, String title, String count) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),

        border: Border.all(color: color.withOpacity(.4)),

        color: color.withOpacity(.08),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(icon, color: color, size: 24),

          const Spacer(),

          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),

          const SizedBox(height: 4),

          Text(
            count,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget aiItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),

      child: Row(
        children: [
          const Icon(Icons.security, color: Colors.purple),

          const SizedBox(width: 10),

          Expanded(
            child: Text(text, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget action(String text) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.green.withOpacity(.1),

        borderRadius: BorderRadius.circular(14),
      ),

      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green),

          const SizedBox(width: 10),

          Expanded(
            child: Text(text, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
