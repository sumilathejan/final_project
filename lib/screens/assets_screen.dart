import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../widgets/navbar.dart';

import 'add_asset_screen.dart';
import 'scan_screen.dart';

class AssetsScreen extends StatefulWidget {
  const AssetsScreen({super.key});

  @override
  State<AssetsScreen> createState() =>
      _AssetsScreenState();
}

class _AssetsScreenState
    extends State<AssetsScreen> {

  Stream<QuerySnapshot> getAssets() {

    final user =
        FirebaseAuth.instance.currentUser;

    return FirebaseFirestore.instance
        .collection("users")
        .doc(user!.uid)
        .collection("assets")
        .orderBy(
          "created_at",
          descending: true,
        )
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF081120),

      bottomNavigationBar:
          const CyberNavbar(
            currentIndex: 1,
          ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation
              .endFloat,

      floatingActionButton: Padding(

        padding:
            const EdgeInsets.only(bottom: 70),

        child: FloatingActionButton(

          backgroundColor:
              const Color(0xFF2979FF),

          child: const Icon(Icons.add),

          onPressed: () {

            Navigator.push(

              context,

              MaterialPageRoute(
                builder:
                    (_) =>
                        const AddAssetScreen(),
              ),
            );
          },
        ),
      ),

      body: Stack(
        children: [

          Positioned.fill(
            child: Image.asset(
              "assets/images/bg.png",
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(

              padding:
                  const EdgeInsets.all(18),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  // =====================================
                  // HEADER
                  // =====================================

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,

                    children: [

                      Row(
                        children: [

                          Image.asset(
                            "assets/images/logo1.png",
                            height: 40,
                          ),

                          const SizedBox(width: 10),

                          const Text(
                            "CyberGuard AI",

                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),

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

                              decoration:
                                  const BoxDecoration(
                                    color: Colors.red,
                                    shape:
                                        BoxShape.circle,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    "Enterprise Assets",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Monitor, assess and scan all company infrastructure assets using AI.",

                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // =====================================
                  // SEARCH
                  // =====================================

                  glassContainer(

                    child: const TextField(

                      style: TextStyle(
                        color: Colors.white,
                      ),

                      decoration: InputDecoration(

                        hintText:
                            "Search assets...",

                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),

                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.white54,
                        ),

                        border: InputBorder.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // =====================================
                  // LOAD ASSETS
                  // =====================================

                  StreamBuilder(

                    stream: getAssets(),

                    builder:
                        (context, snapshot) {

                          if (!snapshot.hasData) {

                            return const Center(
                              child:
                                  CircularProgressIndicator(),
                            );
                          }

                          final assets =
                              snapshot.data!.docs;

                          if (assets.isEmpty) {

                            return const Padding(

                              padding:
                                  EdgeInsets.only(
                                    top: 50,
                                  ),

                              child: Center(

                                child: Text(
                                  "No assets added yet.",

                                  style: TextStyle(
                                    color:
                                        Colors.white54,
                                  ),
                                ),
                              ),
                            );
                          }

                          return Column(

                            children:
                                assets.map((doc) {

                                  final data =
                                      doc.data()
                                          as Map<
                                            String,
                                            dynamic
                                          >;

                                  return assetCard(

                                    docId: doc.id,

                                    title:
                                        data["asset_name"] ??
                                        "",

                                    type:
                                        data["asset_type"] ??
                                        "",

                                    os:
                                        data["operating_system"] ??
                                        "",

                                    ports:
                                        data["open_ports"] ??
                                        "",

                                    software:
                                        data["software_version"] ??
                                        "",

                                    sensitivity:
                                        data["data_sensitivity"] ??
                                        "Low",
                                  );
                                }).toList(),
                          );
                        },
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

  // ==========================================
  // GLASS CONTAINER
  // ==========================================

  Widget glassContainer({
    required Widget child,
  }) {

    return ClipRRect(

      borderRadius:
          BorderRadius.circular(16),

      child: BackdropFilter(

        filter: ImageFilter.blur(
          sigmaX: 20,
          sigmaY: 20,
        ),

        child: Container(

          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),

          decoration: BoxDecoration(

            color:
                const Color(
                  0xFF0F1A2E,
                ).withOpacity(.9),

            borderRadius:
                BorderRadius.circular(16),

            border: Border.all(
              color: Colors.white24,
            ),
          ),

          child: child,
        ),
      ),
    );
  }

  // ==========================================
  // ASSET CARD
  // ==========================================

  Widget assetCard({

    required String docId,

    required String title,

    required String type,

    required String os,

    required String ports,

    required String software,

    required String sensitivity,
  }) {

    Color riskColor = Colors.green;

    if (sensitivity == "Medium") {
      riskColor = Colors.orange;
    }

    if (sensitivity == "High") {
      riskColor = Colors.red;
    }

    return Container(

      margin:
          const EdgeInsets.only(bottom: 18),

      child: ClipRRect(

        borderRadius:
            BorderRadius.circular(18),

        child: BackdropFilter(

          filter: ImageFilter.blur(
            sigmaX: 20,
            sigmaY: 20,
          ),

          child: Container(

            padding:
                const EdgeInsets.all(18),

            decoration: BoxDecoration(

              color:
                  const Color(
                    0xFF0F1A2E,
                  ).withOpacity(.9),

              borderRadius:
                  BorderRadius.circular(18),

              border: Border.all(
                color: Colors.white24,
              ),
            ),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Row(
                  children: [

                    Container(
                      width: 56,
                      height: 56,

                      decoration: BoxDecoration(
                        color:
                            Colors.blue.withOpacity(.2),

                        borderRadius:
                            BorderRadius.circular(
                              16,
                            ),
                      ),

                      child: const Icon(
                        Icons.storage,
                        color: Colors.blue,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          Text(
                            title,

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            "$type • $os",

                            style: const TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(

                      padding:
                          const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),

                      decoration: BoxDecoration(
                        color:
                            riskColor.withOpacity(.2),

                        borderRadius:
                            BorderRadius.circular(
                              20,
                            ),
                      ),

                      child: Text(

                        sensitivity,

                        style: TextStyle(
                          color: riskColor,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Row(
                  children: [

                    const Icon(
                      Icons.hub,
                      color: Colors.white54,
                      size: 18,
                    ),

                    const SizedBox(width: 8),

                    const Text(
                      "Open Ports",

                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const Spacer(),

                    Text(
                      ports,

                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [

                    const Icon(
                      Icons.code,
                      color: Colors.white54,
                      size: 18,
                    ),

                    const SizedBox(width: 8),

                    const Text(
                      "Software",

                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const Spacer(),

                    Expanded(
                      child: Text(
                        software,

                        textAlign: TextAlign.end,

                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                SizedBox(

                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton.icon(

                    style:
                        ElevatedButton.styleFrom(

                          backgroundColor:
                              const Color(
                                0xFF2962FF,
                              ),

                          shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                      14,
                                    ),
                              ),
                        ),

                    icon: const Icon(
                      Icons.radar,
                    ),

                    label: const Text(
                      "Start AI Security Scan",

                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    onPressed: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder:
                              (_) => ScanScreen(

                                assetId: docId,

                                assetName: title,

                                assetType: type,

                                operatingSystem: os,

                                softwareVersion:
                                    software,

                                ports: ports,
                              ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}