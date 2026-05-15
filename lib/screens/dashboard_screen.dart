import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../widgets/navbar.dart';

import 'reports_screen.dart';
import 'security_recommendations_screen.dart';
import 'security_timeline_screen.dart';
import 'scan_history_screen.dart';
import 'breach_analysis_screen.dart';
import 'leak_data_screen.dart';
import 'leak_investigation_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int riskScore = 0;

  int critical = 0;
  int high = 0;
  int medium = 0;
  int low = 0;

  int emails = 0;
  int passwords = 0;
  int phones = 0;
  int cards = 0;

  String assetName = "";

  String recommendation = "";

  String exposure = "";

  String severity = "LOW";

  String cveRisk = "LOW";

  String scanDate = "";

  @override
  void initState() {
    super.initState();

    loadLastScan();
  }

  Future<void> loadLastScan() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("scan_results")
        .orderBy("timestamp", descending: true)
        .limit(1)
        .get();

    if (snapshot.docs.isNotEmpty) {
      final data = snapshot.docs.first.data();

      setState(() {
        riskScore = data["riskScore"] ?? 0;

        emails = data["emailsExposed"] ?? 0;

        passwords = data["passwordsExposed"] ?? 0;

        phones = data["phonesExposed"] ?? 0;

        cards = 0;

        assetName = data["assetName"] ?? "";

        recommendation = data["recommendation"] ?? "";

        exposure = data["exposure"] ?? "";

        severity = data["severity"] ?? "LOW";

        cveRisk = data["cveRisk"] ?? "LOW";

        scanDate = data["timestamp"] != null
            ? data["timestamp"].toDate().toString()
            : "";

        critical = 0;
        high = 0;
        medium = 0;
        low = 0;

        if (severity == "CRITICAL") {
          critical = 1;
        } else if (severity == "HIGH") {
          high = 1;
        } else if (severity == "MEDIUM") {
          medium = 1;
        } else {
          low = 1;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081120),

      bottomNavigationBar: const CyberNavbar(currentIndex: 0),

      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("assets/images/bg.png", fit: BoxFit.cover),
          ),

          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0x88081120),
                    Color(0xAA081120),
                    Color(0xFF081120),
                  ],

                  begin: Alignment.topCenter,

                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          SafeArea(
            child: RefreshIndicator(
              onRefresh: loadLastScan,

              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),

                padding: const EdgeInsets.all(18),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    /// HEADER
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),

                              decoration: BoxDecoration(
                                shape: BoxShape.circle,

                                color: const Color(0xFF2979FF).withOpacity(.15),

                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF2979FF,
                                    ).withOpacity(.5),

                                    blurRadius: 12,
                                  ),
                                ],
                              ),

                              child: Image.asset(
                                "assets/images/logo1.png",
                                height: 28,
                              ),
                            ),

                            const SizedBox(width: 10),

                            const Text(
                              "CyberGuard AI",

                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),

                        Stack(
                          children: [
                            const Icon(
                              Icons.notifications,
                              color: Colors.white,
                              size: 28,
                            ),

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

                    /// AI STATUS CARD
                    glassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),

                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,

                                  color: severity == "CRITICAL"
                                      ? Colors.red.withOpacity(.15)
                                      : severity == "HIGH"
                                      ? Colors.orange.withOpacity(.15)
                                      : severity == "MEDIUM"
                                      ? Colors.yellow.withOpacity(.15)
                                      : Colors.green.withOpacity(.15),
                                ),

                                child: Icon(
                                  Icons.security,

                                  color: severity == "CRITICAL"
                                      ? Colors.red
                                      : severity == "HIGH"
                                      ? Colors.orange
                                      : severity == "MEDIUM"
                                      ? Colors.yellow
                                      : Colors.green,
                                ),
                              ),

                              const SizedBox(width: 14),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      assetName.isEmpty
                                          ? "No AI Scan Yet"
                                          : assetName,

                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    Text(
                                      "AI-powered cybersecurity assessment",

                                      style: TextStyle(
                                        color: Colors.grey.shade400,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          Row(
                            children: [
                              Expanded(
                                child: modernStatusBox(
                                  title: "Overall Risk",

                                  value: severity,

                                  color: severity == "CRITICAL"
                                      ? Colors.red
                                      : severity == "HIGH"
                                      ? Colors.orange
                                      : severity == "MEDIUM"
                                      ? Colors.yellow
                                      : Colors.green,

                                  icon: Icons.warning,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: modernStatusBox(
                                  title: "CVE Threat",

                                  value: cveRisk,

                                  color: cveRisk == "CRITICAL"
                                      ? Colors.red
                                      : cveRisk == "HIGH"
                                      ? Colors.orange
                                      : cveRisk == "MEDIUM"
                                      ? Colors.yellow
                                      : Colors.green,

                                  icon: Icons.bug_report,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          Container(
                            padding: const EdgeInsets.all(16),

                            decoration: BoxDecoration(
                              color: const Color(0xFF13233E),

                              borderRadius: BorderRadius.circular(16),

                              border: Border.all(color: Colors.white10),
                            ),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Icon(
                                  severity == "LOW"
                                      ? Icons.verified
                                      : Icons.priority_high,

                                  color: severity == "LOW"
                                      ? Colors.green
                                      : Colors.orange,
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: Text(
                                    severity == "LOW"
                                        ? "System security is stable. No major vulnerabilities detected by the AI engine."
                                        : recommendation,

                                    style: const TextStyle(
                                      color: Colors.white70,
                                      height: 1.5,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 18),

                          Row(
                            children: [
                              const Icon(
                                Icons.access_time,
                                color: Colors.blue,
                                size: 18,
                              ),

                              const SizedBox(width: 8),

                              Expanded(
                                child: Text(
                                  "Last AI Scan : $scanDate",

                                  style: const TextStyle(color: Colors.grey),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// SECURITY SCORE
                    glassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          /// HEADER
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    const Text(
                                      "Overall Security Score",

                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 8),

                                    const Text(
                                      "AI generated cybersecurity assessment",

                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                padding: const EdgeInsets.all(14),

                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,

                                  color: const Color(
                                    0xFF2979FF,
                                  ).withOpacity(.15),

                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xFF2979FF,
                                      ).withOpacity(.4),

                                      blurRadius: 15,
                                    ),
                                  ],
                                ),

                                child: const Icon(
                                  Icons.verified_user,
                                  color: Color(0xFF4DA3FF),
                                  size: 30,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 28),

                          /// MODERN GAUGE
                          SizedBox(
                            height: 300,

                            child: SfRadialGauge(
                              axes: [
                                RadialAxis(
                                  minimum: 0,

                                  maximum: 100,

                                  showTicks: false,

                                  showLabels: false,

                                  startAngle: 180,

                                  endAngle: 0,

                                  radiusFactor: 0.95,

                                  axisLineStyle: const AxisLineStyle(
                                    thickness: 0.14,
                                    thicknessUnit: GaugeSizeUnit.factor,

                                    color: Color(0xFF12233F),
                                  ),

                                  ranges: [
                                    GaugeRange(
                                      startValue: 0,
                                      endValue: 40,

                                      color: Colors.green,

                                      startWidth: 22,
                                      endWidth: 22,
                                    ),

                                    GaugeRange(
                                      startValue: 40,
                                      endValue: 70,

                                      color: Colors.orange,

                                      startWidth: 22,
                                      endWidth: 22,
                                    ),

                                    GaugeRange(
                                      startValue: 70,
                                      endValue: 100,

                                      color: Colors.red,

                                      startWidth: 22,
                                      endWidth: 22,
                                    ),
                                  ],

                                  pointers: [
                                    NeedlePointer(
                                      value: riskScore.toDouble(),

                                      needleColor: Colors.white,

                                      needleLength: 0.7,

                                      lengthUnit: GaugeSizeUnit.factor,

                                      knobStyle: const KnobStyle(
                                        color: Colors.white,

                                        knobRadius: 0.08,
                                      ),
                                    ),
                                  ],

                                  annotations: [
                                    GaugeAnnotation(
                                      angle: 90,

                                      positionFactor: 0.05,

                                      widget: Column(
                                        mainAxisSize: MainAxisSize.min,

                                        children: [
                                          Text(
                                            "$riskScore",

                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 48,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),

                                          const SizedBox(height: 4),

                                          Text(
                                            severity,

                                            style: TextStyle(
                                              color: severity == "CRITICAL"
                                                  ? Colors.red
                                                  : severity == "HIGH"
                                                  ? Colors.orange
                                                  : severity == "MEDIUM"
                                                  ? Colors.yellow
                                                  : Colors.green,

                                              fontWeight: FontWeight.bold,

                                              fontSize: 16,
                                            ),
                                          ),

                                          const SizedBox(height: 6),

                                          const Text(
                                            "Risk Score",

                                            style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),

                          /// RISK INFO CARDS
                          Row(
                            children: [
                              Expanded(
                                child: riskInfoCard(
                                  color: Colors.green,

                                  title: "LOW",

                                  range: "0-39",

                                  subtitle: "System Secure",
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: riskInfoCard(
                                  color: Colors.orange,

                                  title: "MEDIUM",

                                  range: "40-69",

                                  subtitle: "Needs Attention",
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: riskInfoCard(
                                  color: Colors.red,

                                  title: "HIGH",

                                  range: "70-100",

                                  subtitle: "Critical Threat",
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          /// LAST SCAN
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 16,
                            ),

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),

                              color: const Color(0xFF12233F),

                              border: Border.all(color: Colors.white12),
                            ),

                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),

                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,

                                    color: Colors.blue.withOpacity(.15),
                                  ),

                                  child: const Icon(
                                    Icons.access_time,

                                    color: Colors.blue,
                                  ),
                                ),

                                const SizedBox(width: 14),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [
                                      const Text(
                                        "Last AI Scan",

                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                        ),
                                      ),

                                      const SizedBox(height: 4),

                                      Text(
                                        scanDate,

                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),

                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),

                                    color: const Color(0xFF2962FF),
                                  ),

                                  child: const Row(
                                    children: [
                                      Icon(
                                        Icons.refresh,
                                        color: Colors.white,
                                        size: 18,
                                      ),

                                      SizedBox(width: 8),

                                      Text(
                                        "Refresh",

                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// THREAT SUMMARY
                    const Text(
                      "Threat Summary",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 14),

                    Row(
                      children: [
                        riskBox("Critical", critical.toString(), Colors.red),

                        riskBox("High", high.toString(), Colors.orange),

                        riskBox("Medium", medium.toString(), Colors.yellow),

                        riskBox("Low", low.toString(), Colors.green),
                      ],
                    ),

                    const SizedBox(height: 20),

                    /// EXPOSURE
                    glassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          const Text(
                            "Exposure Analysis",

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 16),

                          Row(
                            children: [
                              const Icon(Icons.warning, color: Colors.orange),

                              const SizedBox(width: 10),

                              Expanded(
                                child: Text(
                                  exposure,

                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// SECURITY CENTER
                    const Text(
                      "Security Center",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    GridView.count(
                      crossAxisCount: 2,

                      shrinkWrap: true,

                      physics: const NeverScrollableScrollPhysics(),

                      crossAxisSpacing: 14,

                      mainAxisSpacing: 14,

                      // ✅ FIX: increased ratio to give cards more height
                      childAspectRatio: 1.05,

                      children: [
                        dashboardActionCard(
                          title: "Reports",

                          subtitle: "AI generated security reports",

                          icon: Icons.description,

                          color: Colors.blue,

                          onTap: () {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) => const ReportsScreen(),
                              ),
                            );
                          },
                        ),

                        dashboardActionCard(
                          title: "Recommendations",

                          subtitle: "AI generated protection fixes",

                          icon: Icons.psychology,

                          color: Colors.orange,

                          onTap: () {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) =>
                                    const SecurityRecommendationsScreen(),
                              ),
                            );
                          },
                        ),

                        dashboardActionCard(
                          title: "Timeline",

                          subtitle: "AI security activity timeline",

                          icon: Icons.timeline,

                          color: Colors.purple,

                          onTap: () {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) => const SecurityTimelineScreen(),
                              ),
                            );
                          },
                        ),

                        dashboardActionCard(
                          title: "Scan History",

                          subtitle: "Previous AI scan records",

                          icon: Icons.history,

                          color: Colors.cyan,

                          onTap: () {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) => const ScanHistoryScreen(),
                              ),
                            );
                          },
                        ),

                        dashboardActionCard(
                          title: "Breach Analysis",

                          subtitle: "Threat & breach investigation",

                          icon: Icons.warning_amber_rounded,

                          color: Colors.red,

                          onTap: () {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) => const BreachAnalysisScreen(),
                              ),
                            );
                          },
                        ),

                        dashboardActionCard(
                          title: "Leak Data",

                          subtitle: "Detected exposed data",

                          icon: Icons.public,

                          color: Colors.amber,

                          onTap: () {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) => const LeakDataScreen(),
                              ),
                            );
                          },
                        ),

                        dashboardActionCard(
                          title: "Leak Investigation",

                          subtitle: "Dark web investigation system",

                          icon: Icons.search,

                          color: Colors.green,

                          onTap: () {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) => const LeakInvestigationScreen(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    /// DATA EXPOSURE
                    const Text(
                      "Detected Data Exposure",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 14),

                    Row(
                      children: [
                        exposureBox(Icons.email, "Emails", emails.toString()),

                        exposureBox(
                          Icons.lock,
                          "Passwords",
                          passwords.toString(),
                        ),

                        exposureBox(Icons.phone, "Phones", phones.toString()),

                        exposureBox(
                          Icons.credit_card,
                          "Cards",
                          cards.toString(),
                        ),
                      ],
                    ),

                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),

      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

        child: Container(
          padding: const EdgeInsets.all(18),

          decoration: BoxDecoration(
            color: const Color(0xFF0F1A2E).withOpacity(.85),

            borderRadius: BorderRadius.circular(20),

            border: Border.all(color: Colors.white24),
          ),

          child: child,
        ),
      ),
    );
  }

  Widget modernStatusBox({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),

        color: const Color(0xFF13233E),

        border: Border.all(color: color.withOpacity(.5)),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),

              const SizedBox(width: 8),

              Text(
                title,

                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            value,

            style: TextStyle(
              color: color,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget riskBox(String title, String value, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(6),

        padding: const EdgeInsets.symmetric(vertical: 16),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),

          color: const Color(0xFF0F1A2E),

          border: Border.all(color: color.withOpacity(.6), width: 1.5),
        ),

        child: Column(
          children: [
            Icon(Icons.shield, color: color),

            const SizedBox(height: 6),

            Text(title, style: TextStyle(color: color)),

            const SizedBox(height: 6),

            Text(
              value,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget exposureBox(IconData icon, String label, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(6),

        padding: const EdgeInsets.symmetric(vertical: 18),

        decoration: BoxDecoration(
          color: const Color(0xFF0F1A2E),

          borderRadius: BorderRadius.circular(18),

          border: Border.all(color: Colors.white24),
        ),

        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF2979FF)),

            const SizedBox(height: 10),

            Text(
              value,

              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            Text(label, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget riskInfoCard({
    required Color color,
    required String title,
    required String range,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: const Color(0xFF12233F),

        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: color.withOpacity(.4)),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Container(
            width: 14,
            height: 14,

            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,

              boxShadow: [
                BoxShadow(color: color.withOpacity(.5), blurRadius: 10),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Text(
            title,

            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            range,

            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            subtitle,

            textAlign: TextAlign.center,

            style: const TextStyle(
              color: Colors.grey,
              fontSize: 11,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // ✅ FIXED: Removed Spacer() and added mainAxisSize: MainAxisSize.min
  Widget dashboardActionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),

        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

          child: Container(
            padding: const EdgeInsets.all(14), // 18 → 14

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),

              color: const Color(0xFF0E1A2E).withOpacity(.9),

              border: Border.all(color: color.withOpacity(.5)),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              mainAxisSize: MainAxisSize.min, // ✅ KEY FIX

              children: [
                Container(
                  padding: const EdgeInsets.all(10), // 14 → 10

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,

                    color: color.withOpacity(.15),
                  ),

                  child: Icon(icon, color: color, size: 22), // 26 → 22
                ),

                const SizedBox(height: 8), // ✅ Spacer() replace කළා

                Text(
                  title,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15, // 17 → 15
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,

                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 11, // 12 → 11
                    height: 1.3,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Text(
                      "Open",

                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(width: 4),

                    Icon(Icons.arrow_forward_ios, size: 11, color: color),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
