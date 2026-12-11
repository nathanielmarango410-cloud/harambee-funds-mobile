import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SmartReminderEngine {
  static String currentWindowLabel() {
    final now = DateTime.now();
    if (now.day >= 28 || now.day <= 3) {
      return 'PEAK SEND WINDOW: End-Month Payday Liquidity';
    }
    if (now.weekday == DateTime.friday && now.hour >= 16) {
      return 'PEAK SEND WINDOW: Friday Evening M-Pesa Surge';
    }
    if (now.weekday == DateTime.sunday && now.hour >= 12) {
      return 'PEAK SEND WINDOW: Sunday Post-Church Drive';
    }
    return 'SMART SCHEDULE: Best Sent Fri 5PM / Sun 1PM';
  }

  static bool isPeakNow() {
    final now = DateTime.now();
    return (now.day >= 28 || now.day <= 3) ||
        (now.weekday == DateTime.friday && now.hour >= 16) ||
        (now.weekday == DateTime.sunday && now.hour >= 12);
  }

  static void sendSmartWhatsApp({
    required String memberName,
    required String phone,
    required String campTitle,
    required String campSub,
    required String payTarget,
    required double pledged,
    required double remaining,
    required double goalRemaining,
    required int streakCount,
    required bool defaulted,
  }) {
    final clean = phone.replaceAll(RegExp(r'[^0-9]'), '');
    final waPh = clean.startsWith('254') ? clean : '254${clean.replaceFirst(RegExp(r'^0'), '')}';

    final hook = defaulted
        ? 'Your group is pushing to hit 100% — only *KES ${goalRemaining.toStringAsFixed(0)}* left on *$campTitle*!'
        : 'Protect your *${streakCount}x On-Time Streak* before Sunday 6:00 PM!';

    final msg = '*HARAMBEE SMART REMINDER*\n'
        'Jambo $memberName! $hook\n\n'
        '• *Group:* $campSub\n'
        '• *Total Pledged:* KES ${pledged.toStringAsFixed(0)}\n'
        '• *Balance Remaining:* KES ${remaining.toStringAsFixed(0)}\n'
        '• *Pay Via:* $payTarget\n\n'
        '_Sent via Harambee Funds Smart Scheduler_';

    launchUrl(Uri.https('wa.me', '/$waPh', {'text': msg}), mode: LaunchMode.externalApplication);
  }
}

class PeakWindowBanner extends StatelessWidget {
  const PeakWindowBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final peak = SmartReminderEngine.isPeakNow();
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: peak ? const Color(0xFFE8F5E9) : const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: peak ? Colors.green : const Color(0xFFD4AF37)),
      ),
      child: Row(
        children: [
          Icon(peak ? Icons.bolt : Icons.schedule, color: peak ? Colors.green : const Color(0xFF0A2540), size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              SmartReminderEngine.currentWindowLabel(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF0A2540)),
            ),
          ),
        ],
      ),
    );
  }
}
