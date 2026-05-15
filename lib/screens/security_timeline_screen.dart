import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SecurityTimelineScreen extends StatefulWidget {
  const SecurityTimelineScreen({super.key});

  @override
  State<SecurityTimelineScreen> createState() => _SecurityTimelineScreenState();
}

class _SecurityTimelineScreenState extends State<SecurityTimelineScreen> {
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

    final assetName = scanData?['assetName'] ?? "";

    final exposure = scanData?['exposure'] ?? "";

    final recommendation = scanData?['recommendation'] ?? "";

    final timestamp = scanData?['timestamp'];

    DateTime? date = timestamp?.toDate();

    String dateText = date != null
        ? "${date.day}/${date.month}/${date.year}"
        : "";

    String timeText = date != null
        ? "${date.hour}:${date.minute.toString().padLeft(2, '0')}"
        : "";

    List<dynamic> timeline =
        scanData?['timeline'] ??
        [
          "AI Scan Started",
          "Intrusion Analysis Completed",
          "CVE Analysis Completed",
          "Exposure Analysis Completed",
          "Recommendation Generated",
        ];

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

                  const SizedBox(height: 26),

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
                                  ? "Security Timeline"
                                  : "$assetName Timeline",

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 4),

                            const Text(
                              "AI generated security event timeline.",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 10),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),

                        decoration: BoxDecoration(
                          color: severity == "HIGH"
                              ? Colors.red.withOpacity(.15)
                              : Colors.orange.withOpacity(.15),

                          borderRadius: BorderRadius.circular(20),

                          border: Border.all(
                            color: severity == "HIGH"
                                ? Colors.red
                                : Colors.orange,
                          ),
                        ),

                        child: Row(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            Icon(
                              Icons.shield,
                              size: 14,

                              color: severity == "HIGH"
                                  ? Colors.red
                                  : Colors.orange,
                            ),

                            const SizedBox(width: 6),

                            Text(
                              severity,

                              style: TextStyle(
                                color: severity == "HIGH"
                                    ? Colors.red
                                    : Colors.orange,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// SESSION CARD
                  glassCard(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(.15),

                            shape: BoxShape.circle,
                          ),

                          child: const Icon(Icons.radar, color: Colors.blue),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              const Text(
                                "AI Scan Session",

                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                "$dateText • Started at $timeText",

                                style: const TextStyle(color: Colors.grey),
                              ),

                              const SizedBox(height: 6),

                              Row(
                                children: const [
                                  Icon(
                                    Icons.circle,
                                    size: 10,
                                    color: Colors.green,
                                  ),

                                  SizedBox(width: 6),

                                  Text(
                                    "Completed",

                                    style: TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        Container(
                          width: 1,
                          height: 50,

                          color: Colors.white10,

                          margin: const EdgeInsets.symmetric(horizontal: 16),
                        ),

                        Column(
                          children: [
                            const Text(
                              "Risk Score",

                              style: TextStyle(color: Colors.grey),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "$riskScore",

                              style: TextStyle(
                                color: severity == "HIGH"
                                    ? Colors.red
                                    : Colors.orange,

                                fontSize: 22,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(width: 10),

                        Container(
                          padding: const EdgeInsets.all(10),

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            color: severity == "HIGH"
                                ? Colors.red.withOpacity(.15)
                                : Colors.orange.withOpacity(.15),
                          ),

                          child: Icon(
                            Icons.warning,

                            color: severity == "HIGH"
                                ? Colors.red
                                : Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// TIMELINE EVENTS
                  timelineItem(
                    timeText,
                    Icons.radar,
                    Colors.blue,
                    timeline[0],
                    "AI security scan initialized for asset analysis.",
                  ),

                  timelineItem(
                    timeText,
                    Icons.bug_report,
                    Colors.orange,
                    timeline[1],
                    intrusionDescription(severity),

                    badge: severity,
                  ),

                  timelineItem(
                    timeText,
                    Icons.storage,
                    Colors.purple,
                    timeline[2],
                    "AI analyzed vulnerability patterns and CVE risks.",

                    badge: severity,
                  ),

                  timelineItem(
                    timeText,
                    Icons.public,
                    Colors.red,
                    timeline[3],
                    exposure,

                    badge: severity,
                  ),

                  timelineItem(
                    timeText,
                    Icons.security,
                    Colors.green,
                    timeline[4],
                    recommendation,

                    badge: "RECOMMENDED",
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

  String intrusionDescription(String severity) {
    if (severity == "CRITICAL") {
      return "Critical intrusion behavior detected during AI analysis.";
    }

    if (severity == "HIGH") {
      return "High-risk security activity detected.";
    }

    if (severity == "MEDIUM") {
      return "Medium-risk suspicious activity identified.";
    }

    return "System appears stable with low threat indicators.";
  }

  /// TIMELINE ITEM
  Widget timelineItem(
    String time,
    IconData icon,
    Color color,
    String title,
    String desc, {
    String? badge,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 26),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          SizedBox(
            width: 70,

            child: Text(
              time,

              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Column(
            children: [
              Container(width: 2, height: 18, color: Colors.white12),

              Container(
                padding: const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  shape: BoxShape.circle,

                  color: color.withOpacity(.15),
                ),

                child: Icon(icon, color: color),
              ),

              Container(width: 2, height: 90, color: Colors.white12),
            ],
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: const Color(0xFF0E1A2E),

                borderRadius: BorderRadius.circular(14),

                border: Border.all(color: color.withOpacity(.5)),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    desc,

                    style: const TextStyle(color: Colors.grey, height: 1.4),
                  ),

                  if (badge != null) ...[
                    const SizedBox(height: 10),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(
                        color: color.withOpacity(.15),

                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        badge,

                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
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
}
