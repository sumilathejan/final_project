import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddAssetScreen extends StatefulWidget {
  const AddAssetScreen({super.key});

  @override
  State<AddAssetScreen> createState() => _AddAssetScreenState();
}

class _AddAssetScreenState extends State<AddAssetScreen> {
  final TextEditingController assetName = TextEditingController();
  final TextEditingController softwareName = TextEditingController();
  final TextEditingController softwareVersion = TextEditingController();
  final TextEditingController openPorts = TextEditingController();

  String assetType = "Server";
  String os = "Ubuntu";
  String authMethod = "SSH Key";
  String sensitivity = "High";

  bool encryption = true;
  bool firewall = true;
  bool externalAccess = true;

  Future<void> saveAsset() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    try {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .collection("assets")
          .add({
            "asset_name": assetName.text.trim(),
            "asset_type": assetType,
            "software_name": softwareName.text.trim(),
            "software_version": softwareVersion.text.trim(),
            "open_ports": openPorts.text.trim(),
            "operating_system": os,
            "authentication_method": authMethod,
            "data_sensitivity": sensitivity,
            "encryption": encryption,
            "firewall": firewall,
            "external_access": externalAccess,
            "created_at": FieldValue.serverTimestamp(),
          });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Asset saved successfully")));

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error saving asset: $e")));
    }
  }

  @override
  void dispose() {
    assetName.dispose();
    softwareName.dispose();
    softwareVersion.dispose();
    openPorts.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081120),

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
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),

                      Image.asset("assets/images/logo1.png", height: 36),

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
                          const Icon(
                            Icons.notifications,
                            color: Colors.white,
                            size: 26,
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

                  const SizedBox(height: 30),

                  const Text(
                    "Add Asset",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Add a new digital asset to monitor and protect.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 24),

                  glassContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sectionTitle(Icons.description, "Basic Information"),

                        const SizedBox(height: 20),

                        textField("Asset Name", assetName, "Enter asset name"),

                        const SizedBox(height: 16),

                        Row(
                          children: [
                            Expanded(
                              child: dropdown(
                                "Asset Type",
                                assetType,
                                ["Server", "Database", "Web App", "Mobile App"],
                                (v) => setState(() => assetType = v!),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: textField(
                                "Software Name",
                                softwareName,
                                "Enter software name",
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        textField(
                          "Software Version",
                          softwareVersion,
                          "Enter software version",
                        ),

                        const Divider(color: Colors.white24, height: 40),

                        sectionTitle(Icons.settings, "System & Configuration"),

                        const SizedBox(height: 20),

                        dropdown("Operating System", os, [
                          "Ubuntu",
                          "CentOS",
                          "Windows",
                          "MacOS",
                        ], (v) => setState(() => os = v!)),

                        const SizedBox(height: 16),

                        textField(
                          "Open Ports",
                          openPorts,
                          "Example: 22, 80, 443",
                        ),

                        const SizedBox(height: 16),

                        dropdown(
                          "Authentication Method",
                          authMethod,
                          ["SSH Key", "Password", "API Token"],
                          (v) => setState(() => authMethod = v!),
                        ),

                        const SizedBox(height: 16),

                        dropdown(
                          "Data Sensitivity Level",
                          sensitivity,
                          ["Low", "Medium", "High", "Critical"],
                          (v) => setState(() => sensitivity = v!),
                        ),

                        const Divider(color: Colors.white24, height: 40),

                        sectionTitle(Icons.security, "Security Settings"),

                        const SizedBox(height: 20),

                        switchTile(
                          "Encryption Enabled",
                          encryption,
                          (v) => setState(() => encryption = v),
                        ),

                        switchTile(
                          "Firewall Enabled",
                          firewall,
                          (v) => setState(() => firewall = v),
                        ),

                        switchTile(
                          "External Access",
                          externalAccess,
                          (v) => setState(() => externalAccess = v),
                        ),

                        const SizedBox(height: 24),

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

                            icon: const Icon(Icons.save),

                            label: const Text(
                              "Save Asset",
                              style: TextStyle(fontSize: 18),
                            ),

                            onPressed: saveAsset,
                          ),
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

  Widget glassContainer({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: const Color(0xFF0F1A2E).withOpacity(.9),
            border: Border.all(color: Colors.white24),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget sectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: Colors.blueAccent),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget textField(
    String label,
    TextEditingController controller,
    String hint,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: const Color(0xFF0F1A2E),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.white24),
            ),
          ),
        ),
      ],
    );
  }

  Widget dropdown(
    String label,
    String value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          initialValue: value,
          dropdownColor: const Color(0xFF0F1A2E),
          items: items
              .map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Text(e, style: const TextStyle(color: Colors.white)),
                ),
              )
              .toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFF0F1A2E),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.white24),
            ),
          ),
        ),
      ],
    );
  }

  Widget switchTile(String title, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.shield, color: Colors.white70),
          const SizedBox(width: 10),
          Expanded(
            child: Text(title, style: const TextStyle(color: Colors.white)),
          ),
          Switch(
            value: value,
            activeThumbColor: Colors.blue,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
