import 'dart:js_interop';
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;
bool _camRegistered = false;
Widget buildNativeCameraView(bool isHost, String hostName) {
  if (!isHost) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F2942), Color(0xFF1E293B)]),
        borderRadius: BorderRadius.circular(14)),
      child: Center(child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.live_tv,
            color: Color(0xFFCEAA0C), size: 46),
          const SizedBox(height: 8),
          Text('$hostName is Live',
            style: const TextStyle(color: Colors.white,
              fontWeight: FontWeight.bold, fontSize: 15)),
          const Text('Connected to in-app group stream',
            style: TextStyle(color: Colors.white70,
              fontSize: 12)),
        ],
      )),
    );
  }
  if (!_camRegistered) {
    _camRegistered = true;
    ui_web.platformViewRegistry.registerViewFactory(
      'harambee-native-cam', (int id) {
        final v = web.document.createElement('video')
            as web.HTMLVideoElement;
        v.autoplay = true;
        v.muted = true;
        v.style.width = '100%';
        v.style.height = '100%';
        v.style.objectFit = 'cover';
        v.style.borderRadius = '14px';
        v.style.transform = 'scaleX(-1)';
        web.window.navigator.mediaDevices
            .getUserMedia(web.MediaStreamConstraints(
              video: true.toJS, audio: true.toJS))
            .toDart.then((stream) => v.srcObject = stream);
        return v;
      });
  }
  return const HtmlElementView(
    viewType: 'harambee-native-cam');
}
