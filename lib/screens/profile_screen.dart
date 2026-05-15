import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../widgets/navbar.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    final email = user?.email ?? "No Email";

    final name = email.split("@").first.replaceAll(".", " ");

    return Scaffold(
      backgroundColor: const Color(0xFF071021),

      bottomNavigationBar: const CyberNavbar(currentIndex: 4),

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
                      /// BACK BUTTON
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },

                        child: Container(
                          padding: const EdgeInsets.all(10),

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            color: const Color(0xFF13233E),

                            border: Border.all(color: Colors.white12),
                          ),

                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),

                      const SizedBox(width: 14),

                      /// LOGO
                      Image.asset("assets/images/logo1.png", height: 34),

                      const SizedBox(width: 10),

                      /// TITLE
                      const Text(
                        "CyberGuard AI",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      /// NOTIFICATION
                      Stack(
                        children: [
                          const Icon(
                            Icons.notifications,
                            color: Colors.white,
                            size: 24,
                          ),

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

                  const SizedBox(height: 30),

                  /// PAGE TITLE
                  const Text(
                    "My Profile",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Manage your cybersecurity account.",

                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 28),

                  /// PROFILE CARD
                  glassCard(
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(22),

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            color: const Color(0xFF2979FF).withOpacity(.15),
                          ),

                          child: const Icon(
                            Icons.person,
                            size: 60,
                            color: Color(0xFF4DA3FF),
                          ),
                        ),

                        const SizedBox(height: 18),

                        Text(
                          name.toUpperCase(),

                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          email,

                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 16),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),

                            color: Colors.green.withOpacity(.15),
                          ),

                          child: const Row(
                            mainAxisSize: MainAxisSize.min,

                            children: [
                              Icon(
                                Icons.verified_user,
                                color: Colors.green,
                                size: 18,
                              ),

                              SizedBox(width: 8),

                              Text(
                                "Secure Account",

                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 28),

                        Divider(color: Colors.white.withOpacity(.1)),

                        const SizedBox(height: 20),

                        profileItem(Icons.email, "Email Address", email),

                        const SizedBox(height: 16),

                        profileItem(
                          Icons.security,
                          "Account Status",
                          "Protected",
                        ),

                        const SizedBox(height: 16),

                        profileItem(
                          Icons.shield,
                          "Security Level",
                          "Enterprise",
                        ),

                        const SizedBox(height: 16),

                        profileItem(
                          Icons.lock,
                          "Authentication",
                          "Firebase Auth",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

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

                  securityCard(
                    Icons.verified,
                    Colors.green,
                    "AI Protection Active",
                    "Your cybersecurity monitoring system is running normally.",
                  ),

                  securityCard(
                    Icons.analytics,
                    Colors.blue,
                    "AI Threat Monitoring",
                    "Real-time AI threat analysis enabled.",
                  ),

                  securityCard(
                    Icons.gpp_good,
                    Colors.orange,
                    "Secure Authentication",
                    "Your account uses Firebase authentication security.",
                  ),

                  const SizedBox(height: 30),

                  /// LOGOUT BUTTON
                  GestureDetector(
                    onTap: () async {
                      await FirebaseAuth.instance.signOut();

                      if (context.mounted) {
                        Navigator.pushAndRemoveUntil(
                          context,

                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),

                          (route) => false,
                        );
                      }
                    },

                    child: Container(
                      width: double.infinity,

                      padding: const EdgeInsets.symmetric(vertical: 16),

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),

                        border: Border.all(color: Colors.red),

                        color: Colors.red.withOpacity(.08),
                      ),

                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Icon(Icons.logout, color: Colors.red),

                          SizedBox(width: 12),

                          Text(
                            "Logout",

                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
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

  Widget glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),

      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

        child: Container(
          padding: const EdgeInsets.all(22),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),

            color: const Color(0xFF0E1A2E).withOpacity(.92),

            border: Border.all(color: Colors.white12),
          ),

          child: child,
        ),
      ),
    );
  }

  Widget profileItem(IconData icon, String title, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),

            color: Colors.blue.withOpacity(.12),
          ),

          child: Icon(icon, color: Colors.blue),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                title,

                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),

              const SizedBox(height: 4),

              Text(
                value,

                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget securityCard(
    IconData icon,
    Color color,
    String title,
    String subtitle,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF0E1A2E),

        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: color.withOpacity(.2)),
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

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  subtitle,

                  style: const TextStyle(color: Colors.grey, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
