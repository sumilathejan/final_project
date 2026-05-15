import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SecurityRecommendationsScreen extends StatefulWidget {
  const SecurityRecommendationsScreen({super.key});

  @override
  State<SecurityRecommendationsScreen> createState() =>
      _SecurityRecommendationsScreenState();
}

class _SecurityRecommendationsScreenState
    extends State<SecurityRecommendationsScreen> {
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

    final severity = scanData?['severity'] ?? "LOW";

    final riskScore = scanData?['riskScore'] ?? 0;

    final recommendation = scanData?['recommendation'] ?? "";

    final exposure = scanData?['exposure'] ?? "";

    final cveRisk = scanData?['cveRisk'] ?? "LOW";

    final intrusion = scanData?['intrusion'] ?? "SAFE";

    final assetName = scanData?['assetName'] ?? "";

    int issues = 0;

    if (severity == "CRITICAL") {
      issues = 5;
    } else if (severity == "HIGH") {
      issues = 4;
    } else if (severity == "MEDIUM") {
      issues = 3;
    } else {
      issues = 1;
    }

    return Scaffold(
      backgroundColor: const Color(0xFF071021),

      body: Stack(
        children: [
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

                  const SizedBox(height: 22),

                  Text(
                    assetName.isEmpty
                        ? "Security Recommendations"
                        : "$assetName Recommendations",

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "AI-generated actions to reduce cybersecurity risks.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  /// SUMMARY CARD
                  summaryCard(severity, riskScore, issues),

                  const SizedBox(height: 24),

                  const Row(
                    children: [
                      Icon(Icons.auto_awesome, color: Colors.blue),

                      SizedBox(width: 8),

                      Text(
                        "Recommended Actions",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  recommendationCard(
                    icon: Icons.lock,
                    title: "Enable Encryption",
                    description: recommendation,

                    note: "Improves security posture",

                    severity: severity,

                    severityColor: Colors.red,

                    buttonText: "Apply Fix",
                  ),

                  recommendationCard(
                    icon: Icons.bug_report,
                    title: "Patch Vulnerability",

                    description: "Detected CVE risk level: $cveRisk",

                    note: "Protects systems from exploits",

                    severity: cveRisk,

                    severityColor: Colors.orange,

                    buttonText: "Patch Now",
                  ),

                  recommendationCard(
                    icon: Icons.storage,
                    title: "Restrict Network Access",

                    description: exposure,

                    note: "Blocks unauthorized exposure",

                    severity: severity,

                    severityColor: Colors.orange,

                    buttonText: "Configure",
                  ),

                  recommendationCard(
                    icon: Icons.verified_user,
                    title: "Enable MFA Authentication",

                    description: "Administrator accounts should use MFA.",

                    note: "Strengthens account protection",

                    severity: "MEDIUM",

                    severityColor: Colors.amber,

                    buttonText: "Enable MFA",
                  ),

                  recommendationCard(
                    icon: Icons.monitor,
                    title: "Monitor Intrusion Activity",

                    description: intrusion,

                    note: "AI detected suspicious activity",

                    severity: severity,

                    severityColor: Colors.red,

                    buttonText: "Start Monitoring",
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

  /// SUMMARY CARD
  Widget summaryCard(String severity, int score, int issues) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: Colors.white24),

        gradient: const LinearGradient(
          colors: [Color(0xFF0E1A2E), Color(0xFF081423)],

          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),

      child: Row(
        children: [
          Expanded(
            child: summaryItem(
              icon: Icons.warning_amber_rounded,

              title: "Risk Level",

              value: severity,

              subtitle: "AI detected threats",

              color: Colors.redAccent,
            ),
          ),

          divider(),

          Expanded(
            child: summaryItem(
              icon: Icons.psychology,

              title: "Security Score",

              value: "$score",

              subtitle: "AI calculated score",

              color: Colors.blueAccent,
            ),
          ),

          divider(),

          Expanded(
            child: summaryItem(
              icon: Icons.assignment,

              title: "Detected Issues",

              value: "$issues",

              subtitle: "Require attention",

              color: Colors.purpleAccent,
            ),
          ),
        ],
      ),
    );
  }

  Widget summaryItem({
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            shape: BoxShape.circle,

            color: color.withOpacity(.15),
          ),

          child: Icon(icon, color: color, size: 22),
        ),

        const SizedBox(height: 8),

        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),

        const SizedBox(height: 6),

        Text(
          value,

          style: TextStyle(
            color: color,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          subtitle,

          textAlign: TextAlign.center,

          style: const TextStyle(color: Colors.grey, fontSize: 11),
        ),
      ],
    );
  }

  /// RECOMMENDATION CARD
  Widget recommendationCard({
    required IconData icon,
    required String title,
    required String description,
    required String note,
    required String severity,
    required Color severityColor,
    required String buttonText,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),

      child: glassCard(
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Container(
                  padding: const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,

                    color: severityColor.withOpacity(.15),
                  ),

                  child: Icon(icon, color: severityColor, size: 28),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        title,

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        description,

                        style: const TextStyle(color: Colors.grey),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Icon(
                            Icons.security,
                            color: Colors.white54,
                            size: 16,
                          ),

                          const SizedBox(width: 6),

                          Expanded(
                            child: Text(
                              note,

                              style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),

                    border: Border.all(color: severityColor),
                  ),

                  child: Text(severity, style: TextStyle(color: severityColor)),
                ),

                const Spacer(),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),

                    border: Border.all(color: Colors.blueAccent),
                  ),

                  child: Row(
                    children: [
                      Text(
                        buttonText,

                        style: const TextStyle(color: Colors.blueAccent),
                      ),

                      const SizedBox(width: 6),

                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 12,
                        color: Colors.blueAccent,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget divider() {
    return Container(
      width: 1,
      height: 60,

      margin: const EdgeInsets.symmetric(horizontal: 10),

      color: Colors.white12,
    );
  }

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
}
