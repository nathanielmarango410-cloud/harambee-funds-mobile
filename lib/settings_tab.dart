import 'package:flutter/material.dart';
Widget buildSettingsTab({
  required Color kNavy,
  required String userName,
  required String userPhone,
  required String userEmail,
  required String settlementRail,
  required bool officialMode,
  required bool waReceipts,
  required bool dueReminders,
  required bool maskContacts,
  required VoidCallback onEditProfile,
  required VoidCallback onChangePass,
  required VoidCallback onEditRail,
  required ValueChanged<bool> onWaChanged,
  required ValueChanged<bool> onDueChanged,
  required ValueChanged<bool> onMaskChanged,
  required VoidCallback onSignOut,
}) {
  return ListView(padding: const EdgeInsets.all(16), children: [
    Text('Fintech Settings, KYC & Security',
      style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: kNavy)),
    const SizedBox(height: 10),
    Card(color: Colors.white, child: ListTile(
      leading: const Icon(Icons.verified_user, color: Color(0xFF059669)),
      title: Text('$userName • $userPhone',
        style: TextStyle(fontWeight: FontWeight.bold, color: kNavy)),
      subtitle: Text('$userEmail • KYC Tier-2 (KES 150,000/tx)'),
      trailing: OutlinedButton(onPressed: onEditProfile, child: const Text('Edit')),
    )),
    Card(color: Colors.white, child: ListTile(
      leading: Icon(Icons.lock_outline, color: kNavy),
      title: const Text('Strong Password (8+ Chars)'),
      subtitle: const Text('Synced with Browser Autofill & Supabase Auth'),
      trailing: ElevatedButton(onPressed: onChangePass, child: const Text('Change')),
    )),
    Card(color: Colors.white, child: ListTile(
      leading: const Icon(Icons.account_balance_wallet, color: Color(0xFF059669)),
      title: Text(settlementRail,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
      subtitle: const Text('M-Pesa STK & Group Settlement Account'),
      trailing: officialMode
        ? OutlinedButton(onPressed: onEditRail, child: const Text('Edit Rail'))
        : const Text('ADMIN LOCKED',
            style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold)),
    )),
    Card(color: Colors.white, child: Column(children: [
      SwitchListTile(title: const Text('WhatsApp & SMS Receipts'),
        value: waReceipts, onChanged: onWaChanged),
      SwitchListTile(title: const Text('Loan & Pledge Reminders'),
        value: dueReminders, onChanged: onDueChanged),
      SwitchListTile(title: const Text('Mask Member Phone Numbers'),
        value: maskContacts, onChanged: onMaskChanged),
    ])),
    const SizedBox(height: 12),
    OutlinedButton.icon(
      style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFFDC2626),
        side: const BorderSide(color: Color(0xFFDC2626)),
        padding: const EdgeInsets.symmetric(vertical: 14)),
      onPressed: onSignOut,
      icon: const Icon(Icons.logout),
      label: const Text('Sign Out of Harambee Funds',
        style: TextStyle(fontWeight: FontWeight.bold)),
    ),
  ]);
}
