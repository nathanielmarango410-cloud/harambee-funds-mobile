import 'package:flutter/material.dart';
Widget buildNativeCameraView(bool isHost, String hostName) {
  return Container(
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF0F2942), Color(0xFF1E3A8A)]),
      borderRadius: BorderRadius.circular(14)),
    child: Center(child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(isHost ? Icons.videocam : Icons.live_tv,
          color: const Color(0xFFCEAA0C), size: 48),
        const SizedBox(height: 8),
        Text(isHost ? 'Broadcasting Live ($hostName)'
          : 'Watching $hostName Live',
          style: const TextStyle(color: Colors.white,
            fontWeight: FontWeight.bold)),
      ],
    )),
  );
}
