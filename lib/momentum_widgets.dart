import 'package:flutter/material.dart';

class FinalStretchBadge extends StatelessWidget {
  final double raised;
  final double goal;
  const FinalStretchBadge({super.key, required this.raised, required this.goal});

  @override
  Widget build(BuildContext context) {
    if (goal <= 0 || (raised / goal) < 0.75) return const SizedBox.shrink();
    final pct = ((raised / goal) * 100).toStringAsFixed(0);
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: Colors.redAccent, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.local_fire_department, color: Colors.white, size: 14),
          const SizedBox(width: 4),
          Text('LIVE • FINAL STRETCH ($pct% FUNDED)', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class MemberStreakBadge extends StatelessWidget {
  final double remainingBalance;
  final int streakCount;
  const MemberStreakBadge({super.key, required this.remainingBalance, this.streakCount = 4});

  @override
  Widget build(BuildContext context) {
    if (remainingBalance > 0) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(left: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFD4AF37))),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.local_fire_department, color: Colors.orange, size: 13),
          const SizedBox(width: 3),
          Text('100% Streak (${streakCount}x)', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF0A2540))),
        ],
      ),
    );
  }
}
