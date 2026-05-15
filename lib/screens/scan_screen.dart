import 'dart:async';
import 'dart:math';
import 'dart:ui';
import 'dashboard_screen.dart';

import 'package:flutter/material.dart';

import '../widgets/navbar.dart';
import '../services/scan_service.dart';

class ScanScreen extends StatefulWidget {
  final String assetId;

  final String assetName;

  final String assetType;

  final String operatingSystem;

  final String softwareVersion;

  final String ports;

  const ScanScreen({
    super.key,

    required this.assetId,

    required this.assetName,

    required this.assetType,

    required this.operatingSystem,

    required this.softwareVersion,

    required this.ports,
  });

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen>
    with SingleTickerProviderStateMixin {
  double progress = 0.0;

  Timer? timer;

  late AnimationController radarController;

  @override
  void initState() {
    super.initState();

    radarController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  // =====================================================
  // START AI SCAN
  // =====================================================

  Future<void> startScan() async {
    setState(() {
      progress = 0;
    });

    timer?.cancel();

    timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        progress += 0.02;
      });

      if (progress >= 1) {
        progress = 1;

        timer.cancel();
      }
    });

    // =====================================================
    // RUN AI SCAN
    // =====================================================

    await ScanService.runAIScan(
      assetId: widget.assetId,

      assetName: widget.assetName,

      assetType: widget.assetType,

      operatingSystem: widget.operatingSystem,

      softwareVersion: widget.softwareVersion,

      ports: widget.ports,

      firewall: false,

      encryption: false,

      externalAccess: true,
    );

    // =====================================================
    // WAIT UNTIL UI FINISHES
    // =====================================================

    await Future.delayed(const Duration(seconds: 1));

    // =====================================================
    // SUCCESS
    // =====================================================

    if (mounted) {
      showDialog(
        context: context,

        barrierDismissible: false,

        builder: (_) => Dialog(
          backgroundColor: Colors.transparent,

          child: Container(
            padding: const EdgeInsets.all(24),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),

              color: const Color(0xFF0F1A2E),

              border: Border.all(color: Colors.blue),
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                Container(
                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,

                    color: Colors.green.withOpacity(.15),
                  ),

                  child: const Icon(
                    Icons.verified,

                    color: Colors.green,

                    size: 50,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "AI Scan Complete",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Your cybersecurity analysis has been completed successfully.",

                  textAlign: TextAlign.center,

                  style: TextStyle(color: Colors.grey, height: 1.5),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,

                  height: 52,

                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2962FF),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    icon: const Icon(Icons.dashboard),

                    label: const Text(
                      "View Dashboard",

                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    onPressed: () {
                      Navigator.pop(context);

                      Navigator.pushReplacement(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const DashboardScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081120),

      bottomNavigationBar: const CyberNavbar(currentIndex: 2),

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
                  // =====================================================
                  // HEADER
                  // =====================================================
                  Row(
                    children: [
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

                  const SizedBox(height: 22),

                  const Text(
                    "AI Security Assessment",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Advanced scanning powered by artificial intelligence.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  // =====================================================
                  // ASSET CARD
                  // =====================================================
                  glassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Row(
                          children: [
                            const Icon(Icons.storage, color: Colors.blue),

                            const SizedBox(width: 10),

                            Expanded(
                              child: Text(
                                widget.assetName,

                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        assetInfo("Asset Type", widget.assetType),

                        assetInfo("Operating System", widget.operatingSystem),

                        assetInfo("Software Version", widget.softwareVersion),

                        assetInfo("Open Ports", widget.ports),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // =====================================================
                  // RADAR CARD
                  // =====================================================
                  glassCard(
                    child: Column(
                      children: [
                        SizedBox(
                          height: 260,

                          child: Stack(
                            alignment: Alignment.center,

                            children: [
                              CustomPaint(
                                size: const Size(260, 260),

                                painter: RadarPainter(),
                              ),

                              AnimatedBuilder(
                                animation: radarController,

                                builder: (context, child) {
                                  return Transform.rotate(
                                    angle: radarController.value * 2 * pi,

                                    child: Container(
                                      width: 240,
                                      height: 240,

                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,

                                        gradient: SweepGradient(
                                          colors: [
                                            Colors.blue.withOpacity(0),

                                            Colors.blue.withOpacity(.6),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "Scanning vulnerabilities...",
                          style: TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 16),

                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),

                                child: LinearProgressIndicator(
                                  minHeight: 10,

                                  value: progress,

                                  backgroundColor: Colors.white10,

                                  color: Colors.blueAccent,
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Text(
                              "${(progress * 100).toInt()}%",

                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // =====================================================
                  // START SCAN BUTTON
                  // =====================================================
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
                        "Start AI Scan",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      onPressed: () async {
                        await startScan();
                      },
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

  // =====================================================
  // GLASS CARD
  // =====================================================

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

  // =====================================================
  // ASSET INFO
  // =====================================================

  Widget assetInfo(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),

      child: Row(
        children: [
          Text("$title : ", style: const TextStyle(color: Colors.grey)),

          Expanded(
            child: Text(
              value,

              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// RADAR PAINTER
// =====================================================

class RadarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.withOpacity(.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    double radius = size.width / 2;

    for (int i = 1; i <= 4; i++) {
      canvas.drawCircle(Offset(radius, radius), radius * (i / 4), paint);
    }

    canvas.drawLine(Offset(radius, 0), Offset(radius, size.height), paint);

    canvas.drawLine(Offset(0, radius), Offset(size.width, radius), paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
