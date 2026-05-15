import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ScanHistoryScreen extends StatefulWidget {
  const ScanHistoryScreen({super.key});

  @override
  State<ScanHistoryScreen> createState() => _ScanHistoryScreenState();
}

class _ScanHistoryScreenState extends State<ScanHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071021),

      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("assets/images/bg.png", fit: BoxFit.cover),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(18),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  _header(),

                  const SizedBox(height: 20),

                  const Text(
                    "Security Scan History",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Review previous AI security scans and assessments.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 24),

                  Expanded(
                    child: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection("scan_results")
                          .orderBy("timestamp", descending: true)
                          .snapshots(),

                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        final scans = snapshot.data!.docs;

                        if (scans.isEmpty) {
                          return const Center(
                            child: Text(
                              "No AI scans yet",
                              style: TextStyle(color: Colors.white70),
                            ),
                          );
                        }

                        return ListView.builder(
                          itemCount: scans.length,

                          itemBuilder: (context, index) {
                            final data =
                                scans[index].data() as Map<String, dynamic>;

                            int score = data["riskScore"] ?? 0;

                            String severity = data["severity"] ?? "LOW";

                            String assetName = data["assetName"] ?? "Unknown";

                            String exposure = data["exposure"] ?? "Secure";

                            String recommendation =
                                data["recommendation"] ?? "";

                            int emails = data["emailsExposed"] ?? 0;

                            int passwords = data["passwordsExposed"] ?? 0;

                            int phones = data["phonesExposed"] ?? 0;

                            Timestamp timestamp = data["timestamp"];

                            DateTime date = timestamp.toDate();

                            String dateText =
                                "${date.day}/${date.month}/${date.year}";

                            String timeText =
                                "${date.hour}:${date.minute.toString().padLeft(2, '0')}";

                            Color color = Colors.green;

                            if (severity == "CRITICAL") {
                              color = Colors.red;
                            } else if (severity == "HIGH") {
                              color = Colors.orange;
                            } else if (severity == "MEDIUM") {
                              color = Colors.yellow;
                            }

                            String issues =
                                "$emails Emails • $passwords Passwords • $phones Phones";

                            return timelineItem(
                              assetName,
                              dateText,
                              timeText,
                              score,
                              severity,
                              issues,
                              recommendation,
                              exposure,
                              color,
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// HEADER
  Widget _header() {
    return Row(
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
              child: CircleAvatar(radius: 4, backgroundColor: Colors.red),
            ),
          ],
        ),
      ],
    );
  }

  /// TIMELINE ITEM
  Widget timelineItem(
    String assetName,
    String date,
    String time,
    int score,
    String risk,
    String issues,
    String recommendation,
    String exposure,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          /// LEFT TIMELINE
          SizedBox(
            width: 90,

            child: Column(
              children: [
                Text(
                  date,
                  textAlign: TextAlign.center,

                  style: const TextStyle(color: Colors.blueAccent),
                ),

                const SizedBox(height: 6),

                Text(
                  time,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),

                const SizedBox(height: 12),

                Icon(
                  risk == "CRITICAL"
                      ? Icons.warning
                      : risk == "HIGH"
                      ? Icons.error
                      : risk == "MEDIUM"
                      ? Icons.info
                      : Icons.check_circle,

                  color: color,
                ),
              ],
            ),
          ),

          /// CENTER LINE
          Column(
            children: [
              Container(width: 2, height: 40, color: Colors.blueAccent),

              Container(
                width: 16,
                height: 16,

                decoration: BoxDecoration(
                  color: Colors.blueAccent,

                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              Container(width: 2, height: 320, color: Colors.blueAccent),
            ],
          ),

          const SizedBox(width: 16),

          /// RIGHT CARD
          Expanded(
            child: glassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  /// TOP
                  Row(
                    children: [
                      radialScore(score, color),

                      const SizedBox(width: 20),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              assetName,

                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              "Risk Score",
                              style: TextStyle(color: Colors.grey),
                            ),

                            Text(
                              "$score /100",

                              style: TextStyle(
                                color: color,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),

                                border: Border.all(color: color),
                              ),

                              child: Text(risk, style: TextStyle(color: color)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const Divider(color: Colors.white12, height: 30),

                  /// ISSUES
                  Text(
                    "Detected Issues",
                    style: TextStyle(color: Colors.grey[400]),
                  ),

                  const SizedBox(height: 6),

                  Text(issues, style: TextStyle(color: color, fontSize: 16)),

                  const SizedBox(height: 18),

                  /// EXPOSURE
                  Row(
                    children: [
                      const Icon(Icons.warning, color: Colors.orange, size: 18),

                      const SizedBox(width: 8),

                      Expanded(
                        child: Text(
                          exposure,

                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  /// RECOMMENDATION
                  Container(
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),

                      color: Colors.blue.withOpacity(.08),

                      border: Border.all(color: Colors.blue),
                    ),

                    child: Row(
                      children: [
                        const Icon(Icons.security, color: Colors.blue),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            recommendation,

                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// VIEW REPORT
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),

                      border: Border.all(color: Colors.blueAccent),
                    ),

                    child: const Row(
                      children: [
                        Icon(Icons.description, color: Colors.blueAccent),

                        SizedBox(width: 10),

                        Text(
                          "View AI Report",
                          style: TextStyle(color: Colors.blueAccent),
                        ),

                        Spacer(),

                        Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.blueAccent,
                          size: 14,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// RADIAL SCORE
  Widget radialScore(int score, Color color) {
    return SizedBox(
      width: 90,
      height: 90,

      child: Stack(
        alignment: Alignment.center,

        children: [
          SizedBox(
            width: 90,
            height: 90,

            child: CircularProgressIndicator(
              value: score / 100,

              strokeWidth: 8,

              color: color,

              backgroundColor: Colors.white12,
            ),
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text(
                "$score",

                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              const Text(
                "/100",

                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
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
            color: const Color(0xFF0E1A2E).withOpacity(.9),

            borderRadius: BorderRadius.circular(16),

            border: Border.all(color: Colors.white24),
          ),

          child: child,
        ),
      ),
    );
  }
}
