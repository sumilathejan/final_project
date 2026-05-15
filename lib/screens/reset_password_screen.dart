import 'dart:ui';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool obscureNew = true;
  bool obscureConfirm = true;

  int passwordStrength = 0;

  void checkStrength(String password) {
    if (password.length < 6) {
      setState(() => passwordStrength = 1);
    } else if (password.length < 10) {
      setState(() => passwordStrength = 2);
    } else {
      setState(() => passwordStrength = 3);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081120),

      body: SafeArea(
        child: Stack(
          children: [
            /// BACKGROUND
            Positioned.fill(
              child: Image.asset("assets/images/bg.png", fit: BoxFit.cover),
            ),

            /// CONTENT
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),

                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

                    child: Container(
                      padding: const EdgeInsets.all(26),

                      decoration: BoxDecoration(
                        color: const Color(0xFF0F1A2E).withOpacity(0.85),
                        borderRadius: BorderRadius.circular(28),

                        border: Border.all(
                          color: const Color(0xFF2979FF).withOpacity(0.6),
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF2979FF).withOpacity(0.35),
                            blurRadius: 25,
                            spreadRadius: 2,
                          ),
                        ],
                      ),

                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          /// LOGO
                          Image.asset("assets/images/logo1.png", height: 80),

                          const SizedBox(height: 10),

                          const Text(
                            "CyberGuard AI",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 16),

                          const Text(
                            "Reset your password.",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 6),

                          const Text(
                            "Create a new secure password for your account.",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey),
                          ),

                          const SizedBox(height: 26),

                          /// NEW PASSWORD
                          const Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "New Password",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),

                          const SizedBox(height: 8),

                          TextField(
                            controller: newPasswordController,
                            obscureText: obscureNew,
                            onChanged: checkStrength,

                            style: const TextStyle(color: Colors.white),

                            decoration: InputDecoration(
                              hintText: "Enter your new password",
                              hintStyle: const TextStyle(color: Colors.grey),

                              prefixIcon: const Icon(
                                Icons.lock_outline,
                                color: Colors.grey,
                              ),

                              suffixIcon: IconButton(
                                icon: Icon(
                                  obscureNew
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    obscureNew = !obscureNew;
                                  });
                                },
                              ),

                              filled: true,
                              fillColor: const Color(0xFF0F1A2E),

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: Colors.white24,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: Color(0xFF2979FF),
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          /// CONFIRM PASSWORD
                          const Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Confirm Password",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),

                          const SizedBox(height: 8),

                          TextField(
                            controller: confirmPasswordController,
                            obscureText: obscureConfirm,

                            style: const TextStyle(color: Colors.white),

                            decoration: InputDecoration(
                              hintText: "Confirm your new password",
                              hintStyle: const TextStyle(color: Colors.grey),

                              prefixIcon: const Icon(
                                Icons.lock_outline,
                                color: Colors.grey,
                              ),

                              suffixIcon: IconButton(
                                icon: Icon(
                                  obscureConfirm
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    obscureConfirm = !obscureConfirm;
                                  });
                                },
                              ),

                              filled: true,
                              fillColor: const Color(0xFF0F1A2E),

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: Colors.white24,
                                ),
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: Color(0xFF2979FF),
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          /// PASSWORD STRENGTH
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: passwordStrength >= 1
                                        ? Colors.red
                                        : Colors.white24,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Container(
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: passwordStrength >= 2
                                        ? Colors.orange
                                        : Colors.white24,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Container(
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: passwordStrength >= 3
                                        ? Colors.green
                                        : Colors.white24,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Weak", style: TextStyle(color: Colors.red)),
                              Text(
                                "Medium",
                                style: TextStyle(color: Colors.orange),
                              ),
                              Text(
                                "Strong",
                                style: TextStyle(color: Colors.green),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          /// UPDATE BUTTON
                          Container(
                            width: double.infinity,
                            height: 55,

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),

                              gradient: const LinearGradient(
                                colors: [Color(0xFF2979FF), Color(0xFF2962FF)],
                              ),
                            ),

                            child: const Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.lock, color: Colors.white),
                                  SizedBox(width: 10),
                                  Text(
                                    "Update Password",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          /// SECURITY INFO BOX
                          Container(
                            padding: const EdgeInsets.all(14),

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.white24),
                            ),

                            child: const Row(
                              children: [
                                Icon(Icons.security, color: Color(0xFF00D1FF)),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    "For your security, use a strong password with letters, numbers, and symbols.",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 18),

                          /// DIVIDER
                          Row(
                            children: const [
                              Expanded(child: Divider(color: Colors.white24)),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  "or",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                              Expanded(child: Divider(color: Colors.white24)),
                            ],
                          ),

                          const SizedBox(height: 16),

                          /// BACK TO LOGIN
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const LoginScreen(),
                                ),
                              );
                            },

                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.arrow_back,
                                  color: Color(0xFF00D1FF),
                                ),
                                SizedBox(width: 6),
                                Text(
                                  "Back to Sign In",
                                  style: TextStyle(
                                    color: Color(0xFF00D1FF),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
