import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/navbar.dart';
import '../services/pdf_service.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  Map<String, dynamic>? latestScan;

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadLatestScan();
  }

  Future<void> loadLatestScan() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('scan_results')
        .orderBy('timestamp', descending: true)
        .limit(1)
        .get();

    setState(() {
      if (snapshot.docs.isNotEmpty) {
        latestScan = snapshot.docs.first.data();
      }

      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        backgroundColor: Color(0xFF071021),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final severity = latestScan?['severity'] ?? "LOW";
    final riskScore = latestScan?['riskScore'] ?? 0;
    final recommendation = latestScan?['recommendation'] ?? "";
    final exposure = latestScan?['exposure'] ?? "";
    final assetName = latestScan?['assetName'] ?? "";
    final emails = latestScan?['emailsExposed'] ?? 0;
    final passwords = latestScan?['passwordsExposed'] ?? 0;
    final phones = latestScan?['phonesExposed'] ?? 0;
    final timestamp = latestScan?['timestamp'];

    final intrusion = latestScan?['intrusion'] ?? "SAFE";
    final breachRisk = latestScan?['breachRisk'] ?? "LOW";
    final cveRisk = latestScan?['cveRisk'] ?? "LOW";

    DateTime? date = timestamp?.toDate();

    String dateText = date != null
        ? "${date.day}/${date.month}/${date.year}"
        : "";

    String timeText = date != null
        ? "${date.hour}:${date.minute.toString().padLeft(2, '0')}"
        : "";

    Color riskColor = Colors.green;

    if (severity == "CRITICAL") {
      riskColor = Colors.red;
    } else if (severity == "HIGH") {
      riskColor = Colors.orange;
    } else if (severity == "MEDIUM") {
      riskColor = Colors.yellow;
    }

    String aiSummary =
        """
CyberGuard AI detected a $severity level cybersecurity threat affecting the asset "$assetName".

The AI engine identified potential exposure risks associated with $exposure.

Detected security indicators suggest that the system may be vulnerable to intrusion attempts, credential leaks, and infrastructure exploitation.

A total risk score of $riskScore/100 was calculated based on intrusion analysis, breach intelligence, CVE assessment, exposed ports, and infrastructure weaknesses.

AI estimated:
• $emails exposed email records
• $passwords compromised passwords
• $phones exposed phone records

Immediate remediation actions are strongly recommended to reduce attack surface exposure and prevent potential data compromise.
""";

    return Scaffold(
      backgroundColor: const Color(0xFF071021),
      bottomNavigationBar: const CyberNavbar(currentIndex: 3),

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
                      Image.asset("assets/images/logo1.png", height: 34),

                      const SizedBox(width: 10),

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
                  const Text(
                    "AI Reports",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Real-time AI cybersecurity reports and exports.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  /// MAIN REPORT CARD
                  latestReportCard(
                    severity,
                    riskScore,
                    riskColor,
                    assetName,
                    dateText,
                    timeText,
                    emails,
                    passwords,
                    exposure,
                    recommendation,
                    phones,
                    intrusion,
                    breachRisk,
                    cveRisk,
                  ),

                  const SizedBox(height: 25),

                  /// GENERATED REPORTS
                  Row(
                    children: [
                      const Text(
                        "Generated Reports",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),

                        decoration: BoxDecoration(
                          color: const Color(0xFF13233E),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: const Row(
                          children: [
                            Text(
                              "Latest",
                              style: TextStyle(color: Colors.white70),
                            ),

                            Icon(
                              Icons.keyboard_arrow_down,
                              color: Colors.white70,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection("scan_results")
                        .orderBy("timestamp", descending: true)
                        .snapshots(),

                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      final scans = snapshot.data!.docs;

                      return Column(
                        children: scans.map((doc) {
                          final data = doc.data() as Map<String, dynamic>;

                          final risk = data["severity"] ?? "LOW";
                          final score = data["riskScore"] ?? 0;
                          final asset = data["assetName"] ?? "";
                          final timestamp = data["timestamp"];

                          DateTime d = timestamp.toDate();

                          String reportDate =
                              "${d.day}/${d.month}/${d.year} • ${d.hour}:${d.minute.toString().padLeft(2, '0')}";

                          Color c = Colors.green;

                          if (risk == "CRITICAL") {
                            c = Colors.red;
                          } else if (risk == "HIGH") {
                            c = Colors.orange;
                          } else if (risk == "MEDIUM") {
                            c = Colors.yellow;
                          }

                          return reportItem(
                            Icons.shield,
                            c,
                            asset,
                            reportDate,
                            risk,
                            score,
                          );
                        }).toList(),
                      );
                    },
                  ),

                  const SizedBox(height: 24),

                  /// PDF DOWNLOAD ONLY
                  const Text(
                    "Download Report",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),

                  GestureDetector(
                    onTap: () async {
                      await PdfService.generateAIReport(
                        assetName: assetName,
                        severity: severity,
                        riskScore: riskScore,
                        exposure: exposure,
                        recommendation: recommendation,
                        emails: emails,
                        passwords: passwords,
                        phones: phones,
                        intrusion: intrusion,
                        breachRisk: breachRisk,
                        cveRisk: cveRisk,
                      );
                    },

                    child: optionItem(
                      Icons.picture_as_pdf,
                      Colors.red,
                      "Download PDF Report",
                      "Generate AI-powered security report PDF.",
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// AI GENERATED REPORT
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: const Color(0xFF0E1A2E),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white12),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),

                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.blue.withOpacity(.15),
                              ),

                              child: const Icon(
                                Icons.auto_awesome,
                                color: Colors.blue,
                              ),
                            ),

                            const SizedBox(width: 14),

                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    "AI Executive Summary",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(height: 4),

                                  Text(
                                    "Automatically generated cybersecurity assessment",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        Text(
                          aiSummary,
                          style: const TextStyle(
                            color: Colors.white70,
                            height: 1.7,
                            fontSize: 14,
                          ),
                        ),

                        const SizedBox(height: 120),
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

  Widget latestReportCard(
    String severity,
    int score,
    Color color,
    String asset,
    String date,
    String time,
    int emails,
    int passwords,
    String exposure,
    String recommendation,
    int phones,
    String intrusion,
    String breachRisk,
    String cveRisk,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF0E1A2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
      ),

      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withOpacity(.15),
                ),

                child: Icon(Icons.shield, size: 34, color: color),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      "Overall Risk Level",
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      severity,
                      style: TextStyle(
                        color: color,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "$date • $time",
                      style: const TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 6),

                    Text(asset, style: const TextStyle(color: Colors.white)),
                  ],
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,

                children: [
                  const Text(
                    "Risk Score",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    "$score/100",
                    style: TextStyle(
                      color: color,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "$emails Emails",
                    style: const TextStyle(color: Colors.red),
                  ),

                  Text(
                    "$passwords Passwords",
                    style: const TextStyle(color: Colors.orange),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          GestureDetector(
            onTap: () async {
              await PdfService.generateAIReport(
                assetName: asset,
                severity: severity,
                riskScore: score,
                exposure: exposure,
                recommendation: recommendation,
                emails: emails,
                passwords: passwords,
                phones: phones,
                intrusion: intrusion,
                breachRisk: breachRisk,
                cveRisk: cveRisk,
              );
            },

            child: Container(
              width: double.infinity,

              padding: const EdgeInsets.symmetric(vertical: 12),

              decoration: BoxDecoration(
                color: const Color(0xFF13233E),
                borderRadius: BorderRadius.circular(10),
              ),

              child: const Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    Icon(Icons.picture_as_pdf, color: Colors.white70),

                    SizedBox(width: 10),

                    Text(
                      "Download Full AI Report",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget reportItem(
    IconData icon,
    Color color,
    String title,
    String date,
    String risk,
    int score,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFF0E1A2E),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(.15),
            ),

            child: Icon(icon, color: color),
          ),

          const SizedBox(width: 14),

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

                const SizedBox(height: 4),

                Text(date, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),

          Column(
            children: [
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
                  risk,
                  style: TextStyle(color: color, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 6),

              Text("$score/100", style: const TextStyle(color: Colors.grey)),
            ],
          ),

          const SizedBox(width: 8),

          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white54),
        ],
      ),
    );
  }

  Widget optionItem(IconData icon, Color color, String title, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFF0E1A2E),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: color.withOpacity(.15),
            ),

            child: Icon(icon, color: color),
          ),

          const SizedBox(width: 14),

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

                const SizedBox(height: 4),

                Text(desc, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),

          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white54),
        ],
      ),
    );
  }
}
