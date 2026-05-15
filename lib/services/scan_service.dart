import 'package:cloud_firestore/cloud_firestore.dart';
import 'api_service.dart';

class ScanService {
  static Future<void> runAIScan({
    required String assetId,
    required String assetName,
    required String assetType,
    required String operatingSystem,
    required String softwareVersion,
    required String ports,

    required bool firewall,
    required bool encryption,
    required bool externalAccess,
  }) async {
    // =====================================================
    // AI INPUT GENERATION
    // =====================================================

    int duration = 15;

    int srcBytes = ports.length * 1500;

    int dstBytes = softwareVersion.length * 1000;

    int count = ports.split(",").length;

    // =====================================================
    // MODEL 1 — INTRUSION
    // =====================================================

    final intrusion = await ApiService.predictIntrusion(
      duration: duration,
      srcBytes: srcBytes,
      dstBytes: dstBytes,
      count: count,
    );

    // =====================================================
    // MODEL 2 — BREACH
    // =====================================================

    String sector = "Technology";

    if (assetType.toLowerCase().contains("database")) {
      sector = "Financial";
    }

    if (assetType.toLowerCase().contains("server")) {
      sector = "Infrastructure";
    }

    final breach = await ApiService.predictBreach(
      sector: sector,
      method: "Hacked",
    );

    // =====================================================
    // MODEL 3 — CVE ANALYSIS
    // =====================================================

    final cve = await ApiService.predictCVE(
      description:
          "$softwareVersion remote vulnerability detected on $operatingSystem server with open ports $ports",

      score: 9.8,
    );

    // =====================================================
    // AI RISK ENGINE
    // =====================================================

    int riskScore = 0;

    /// INTRUSION MODEL
    if (intrusion == "ATTACK DETECTED") {
      riskScore += 35;
    } else {
      riskScore += 10;
    }

    /// BREACH MODEL
    if (breach == "HIGH") {
      riskScore += 30;
    }

    if (breach == "MEDIUM") {
      riskScore += 20;
    }

    if (breach == "LOW") {
      riskScore += 10;
    }

    /// CVE MODEL
    if (cve['risk'] == "HIGH") {
      riskScore += 40;
    }

    if (cve['risk'] == "MEDIUM") {
      riskScore += 25;
    }

    if (cve['risk'] == "LOW") {
      riskScore += 10;
    }

    /// SECURITY SETTINGS
    if (firewall == false) {
      riskScore += 20;
    }

    if (encryption == false) {
      riskScore += 20;
    }

    if (externalAccess == true) {
      riskScore += 15;
    }

    /// DANGEROUS PORTS
    if (ports.contains("21")) {
      riskScore += 15;
    }

    if (ports.contains("22")) {
      riskScore += 5;
    }

    if (ports.contains("23")) {
      riskScore += 20;
    }

    if (ports.contains("3306")) {
      riskScore += 20;
    }

    if (ports.contains("8080")) {
      riskScore += 15;
    }

    /// LIMIT
    if (riskScore > 100) {
      riskScore = 100;
    }

    // =====================================================
    // FINAL SEVERITY
    // =====================================================

    String severity = "LOW";

    if (riskScore >= 80) {
      severity = "CRITICAL";
    } else if (riskScore >= 55) {
      severity = "HIGH";
    } else if (riskScore >= 35) {
      severity = "MEDIUM";
    }

    // =====================================================
    // EXPOSURE ANALYSIS
    // =====================================================

    String exposure = "Secure";

    if (ports.contains("3306")) {
      exposure = "Database Exposure";
    }

    if (ports.contains("8080")) {
      exposure = "Public API Exposure";
    }

    if (ports.contains("21")) {
      exposure = "FTP Exposure";
    }

    if (ports.contains("23")) {
      exposure = "Telnet Exposure";
    }

    // =====================================================
    // AI LEAK ESTIMATION
    // =====================================================

    int emails = 0;
    int passwords = 0;
    int phones = 0;

    if (severity == "CRITICAL") {
      emails = 15000;
      passwords = 9000;
      phones = 5000;
    }

    if (severity == "HIGH") {
      emails = 7000;
      passwords = 4000;
      phones = 2000;
    }

    if (severity == "MEDIUM") {
      emails = 2000;
      passwords = 1000;
      phones = 400;
    }

    // =====================================================
    // FIREBASE SAVE
    // =====================================================

    await FirebaseFirestore.instance.collection('scan_results').add({
      "assetId": assetId,

      "assetName": assetName,

      "assetType": assetType,

      "operatingSystem": operatingSystem,

      "softwareVersion": softwareVersion,

      "ports": ports,

      "intrusion": intrusion,

      "breachRisk": breach,

      "cveRisk": cve['risk'],

      "recommendation": cve['recommendation'],

      "riskScore": riskScore,

      "severity": severity,

      "exposure": exposure,

      "emailsExposed": emails,

      "passwordsExposed": passwords,

      "phonesExposed": phones,

      "firewall": firewall,

      "encryption": encryption,

      "externalAccess": externalAccess,

      "timestamp": DateTime.now(),
    });
  }
}
