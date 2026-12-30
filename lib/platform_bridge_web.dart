import 'dart:convert';
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;
class PlatformBridge {
  static String _registered = '';
  static String? getItem(String k) {
    try { return web.window.localStorage.getItem(k); }
    catch (_) { return null; }
  }
  static void setItem(String k, String v) {
    try { web.window.localStorage.setItem(k, v); } catch (_) {}
  }
  static void onOnline(VoidCallback cb) {
    try {
      web.EventStreamProviders.onlineEvent
          .forTarget(web.window).listen((_) => cb());
    } catch (_) {}
  }
  static void downloadHtml(String html, String filename) {
    final u = Uri.dataFromString(
      html, mimeType: 'application/vnd.ms-excel', encoding: utf8,
    ).toString();
    (web.document.createElement('a') as web.HTMLAnchorElement
      ..href = u..download = filename).click();
  }
  static Widget buildLiveVideo(String slug) {
    final viewType = 'harambee-cam-$slug';
    if (_registered != viewType) {
      _registered = viewType;
      ui_web.platformViewRegistry.registerViewFactory(viewType, (id) {
        final el = web.document.createElement('iframe')
            as web.HTMLIFrameElement;
        el.src = 'https://jit.si';
        el.style.border = 'none';
        el.style.width = '100%';
        el.style.height = '100%';
        el.style.borderRadius = '12px';
        el.allow = 'camera; microphone; fullscreen; autoplay';
        return el;
      });
    }
    return HtmlElementView(viewType: viewType);
  }
}
