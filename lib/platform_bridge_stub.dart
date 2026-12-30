import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
class PlatformBridge {
  static String? getItem(String k) => null;
  static void setItem(String k, String v) {}
  static void onOnline(VoidCallback cb) {}
  static void downloadHtml(String html, String filename) {}
  static Widget buildLiveVideo(String slug) {
    final url = 'https://jit.si';
    return Center(child: ElevatedButton.icon(
      onPressed: () => launchUrl(Uri.parse(url)),
      icon: const Icon(Icons.videocam),
      label: const Text('Join Live Camera Room'),
    ));
  }
}
