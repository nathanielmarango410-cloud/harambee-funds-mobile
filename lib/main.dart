import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'momentum_widgets.dart';

void main() => runApp(const HarambeeApp());

const Color kNavy = Color(0xFF0A2540);
const Color kGold = Color(0xFFD4AF37);
const Color kBg = Color(0xFFF6F9FC);
const Color kBorder = Color(0xFFE2E8F0);
const String kGatewayUrl = 'https://onrender.com';

class Camp {
  final String title, cat, sub, handle, legalReceiver, payTarget;
  final bool isVerified;
  final double goal;
  double raised;
  Camp(this.title, this.cat, this.sub, this.goal, this.raised, this.payTarget, {this.handle = '', this.legalReceiver = '', this.isVerified = false});
}

class TxItem {
  final String ref, name, camp, phone, method;
  final double amt;
  bool confirmed;
  TxItem(this.ref, this.name, this.camp, this.amt, {this.phone = '254700000000', this.method = 'M-Pesa STK Push', this.confirmed = true});
}

class Pledge {
  final String name, phone, camp;
  final double amt;
  double paid;
  final int streakCount;
  final bool defaulted;
  Pledge(this.name, this.phone, this.camp, this.amt, this.paid, {this.streakCount = 1, this.defaulted = false});
  double get rem => (amt - paid).clamp(0, amt);
}

class HarambeeApp extends StatelessWidget {
  const HarambeeApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Harambee Funds',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: kBg, primaryColor: kNavy),
      home: const PortalPage(),
    );
  }
}

class PortalPage extends StatefulWidget {
  const PortalPage({super.key});
  @override
  State<PortalPage> createState() => _PortalPageState();
}

class _PortalPageState extends State<PortalPage> {
  int _tab = 0;
  bool _officialMode = false;
  bool _maskContacts = false;
  String _search = '';

  final List<Camp> _camps = [
    Camp("Mama Lima Children's Home", 'WELFARE', 'Registered Children Trust • Nairobi', 500000, 425000, 'Paybill 400222 • Acc: MAMALIMA', handle: '@mamalima', legalReceiver: 'MAMA LIMA CHILDREN HOME TRUST', isVerified: true),
    Camp('Umoja Investment Chama', 'CHAMA', 'Monthly Table Banking Pool', 300000, 240000, 'Pochi / M-Pesa: 0740511134', handle: '@umojachama', legalReceiver: 'UMOJA WELFARE GROUP', isVerified: true),
    Camp('Western Region Medical Welfare', 'WELFARE', 'Emergency Hospital & Welfare Fund', 600000, 390000, 'Paybill 522522 • Acc: 1290441', handle: '@westerncare', legalReceiver: 'WESTERN WELFARE SOCIETY', isVerified: true),
    Camp('St. Augustine Sanctuary Roof Drive', 'CHURCH DRIVES', 'Parish Development Committee', 1000000, 810000, 'Paybill 247247 • Acc: 089211', handle: '@staugustine', legalReceiver: 'ST AUGUSTINE PARISH', isVerified: true),
    Camp('St. Augustine Tree Nursery Launch', 'EVENTS', 'Community Reforestation & Harambee', 150000, 118000, 'Buy Goods Till: 849201'),
  ];

  final List<TxItem> _txs = [
    TxItem('SJK89L2M1P', 'Nathaniel Marango', 'Western Region Medical Welfare', 5000, phone: '254740511134'),
    TxItem('SJK548CONF', 'Grace Wanjiku', "Mama Lima Children's Home", 12000, phone: '254712345678'),
    TxItem('SJK993CONF', 'David Ochieng', 'St. Augustine Sanctuary Roof Drive', 25000, phone: '254722111222'),
  ];

  final List<(String, String, String, double)> _payouts = [
    ('OUT89M4K2', 'Kenyatta Hospital Bill (Beneficiary)', 'Western Region Medical Welfare', 150000),
  ];

  final List<Pledge> _pledges = [
    Pledge('Mary Njeri', '0722987654', 'Umoja Investment Chama', 5000, 5000, streakCount: 6),
    Pledge('Grace Wanjiku', '0712345678', "Mama Lima Children's Home", 12000, 12000, streakCount: 4),
    Pledge('Peter Kamau', '0711223344', "Mama Lima Children's Home", 10000, 4000, streakCount: 1),
    Pledge('Brian Mutua', '0733445566', 'St. Augustine Sanctuary Roof Drive', 8000, 0, defaulted: true),
  ];

  String _mask(String v) => (!_maskContacts || v.length < 6) ? v : '${v.substring(0, 4)}****${v.substring(v.length - 2)}';
  void _toggleOfficial() {
    if (_officialMode) {
      setState(() => _officialMode = false);
      return;
    }
    final pinC = TextEditingController();
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        title: const Text('Unlock Official Committee Mode', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold)),
        content: TextField(controller: pinC, obscureText: true, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Enter PIN (1234)', border: OutlineInputBorder())),
        actions: [
          TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: kNavy, foregroundColor: kGold),
            onPressed: () {
              if (pinC.text.trim() == '1234') setState(() => _officialMode = true);
              Navigator.pop(x);
            },
            child: const Text('Unlock'),
          ),
        ],
      ),
    );
  }

  void _contributeModal(Camp cp) {
    final nameC = TextEditingController(text: 'Nathaniel Marango');
    final phoneC = TextEditingController(text: '740511134');
    final amtC = TextEditingController(text: '100');
    String channel = 'M-Pesa STK Push';
    showDialog(
      context: context,
      builder: (x) => StatefulBuilder(
        builder: (x, setD) => AlertDialog(
          title: Text('Contribute to ${cp.title}', style: const TextStyle(color: kNavy, fontWeight: FontWeight.bold, fontSize: 16)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (cp.isVerified)
                  Container(
                    padding: const EdgeInsets.all(8),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(8), border: Border.all(color: kGold)),
                    child: Text('${cp.handle} VERIFIED • Confirm M-Pesa screen shows:\n${cp.legalReceiver}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: kNavy)),
                  ),
                Text('Channel: ${cp.payTarget}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: kNavy)),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: channel,
                  items: ['M-Pesa STK Push', 'Paybill', 'Buy Goods Till', 'M-Pesa Send Money'].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
                  onChanged: (v) => setD(() => channel = v ?? channel),
                ),
                const SizedBox(height: 8),
                TextField(controller: nameC, decoration: const InputDecoration(labelText: 'Contributor Name', border: OutlineInputBorder())),
                const SizedBox(height: 8),
                TextField(controller: phoneC, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Safaricom Number (e.g. 740511134)', border: OutlineInputBorder())),
                const SizedBox(height: 8),
                TextField(controller: amtC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount (KES)', border: OutlineInputBorder())),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: kNavy, foregroundColor: kGold),
              onPressed: () async {
                final amt = double.tryParse(amtC.text) ?? 0;
                if (amt <= 0) return;
                final clean = phoneC.text.replaceAll(RegExp(r'[^0-9]'), '');
                final msisdn = clean.startsWith('254') ? clean : '254${clean.replaceFirst(RegExp(r'^0'), '')}';
                Navigator.pop(x);
                setState(() {
                  cp.raised += amt;
                  _txs.insert(0, TxItem('STK_${DateTime.now().millisecond}', nameC.text.trim(), cp.title, amt, phone: msisdn, method: channel, confirmed: false));
                });
                try {
                  await http.post(Uri.parse(kGatewayUrl), headers: {'Content-Type': 'application/json'}, body: jsonEncode({'phone': msisdn, 'amount': amt.toInt(), 'accountReference': cp.title}));
                } catch (_) {}
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: kNavy, content: Text('M-Pesa prompt sent to $msisdn for KES ${amt.toStringAsFixed(0)}!', style: const TextStyle(color: kGold))));
                }
              },
              child: const Text('Send M-Pesa Payment', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  void _copyPayInfo(Camp cp) {
    final txt = '*${cp.title.toUpperCase()}* ${cp.isVerified ? "(${cp.handle} VERIFIED)" : ""}\n• *Pay Via:* ${cp.payTarget}\n• *Registered Name:* ${cp.legalReceiver}\n• *Progress:* KES ${cp.raised.toStringAsFixed(0)} / ${cp.goal.toStringAsFixed(0)}';
    Clipboard.setData(ClipboardData(text: txt));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: kNavy, content: Text('Copied ${cp.title} details!', style: const TextStyle(color: kGold))));
  }

  void _shareWa(Camp cp) {
    final pct = ((cp.raised / cp.goal) * 100).toStringAsFixed(0);
    final msg = '*HARAMBEE DRIVE UPDATE*\n*${cp.title}* is now *$pct% funded* (KES ${cp.raised.toStringAsFixed(0)} / ${cp.goal.toStringAsFixed(0)}).\nChannel: *${cp.payTarget}*\nContribute live: https://onrender.com';
    launchUrl(Uri.https('wa.me', '/', {'text': msg}), mode: LaunchMode.externalApplication);
  }

  void _remindPledge(Pledge p) {
    final cp = _camps.firstWhere((c) => c.title == p.camp, orElse: () => _camps.first);
    final clean = p.phone.replaceAll(RegExp(r'[^0-9]'), '');
    final waPh = clean.startsWith('254') ? clean : '254${clean.replaceFirst(RegExp(r'^0'), '')}';
    final msg = '*HARAMBEE PLEDGE REMINDER*\nJambo ${p.name}, warm greetings from *${cp.sub}*!\n• *Pledged:* KES ${p.amt.toStringAsFixed(0)}\n• *Remaining Balance:* KES ${p.rem.toStringAsFixed(0)}\n• *Pay Via:* ${cp.payTarget}';
    launchUrl(Uri.https('wa.me', '/$waPh', {'text': msg}), mode: LaunchMode.externalApplication);
  }

  void _recordPayout() {
    final toC = TextEditingController(), refC = TextEditingController(text: 'MPESA_OUT'), amtC = TextEditingController();
    String sel = _camps.first.title;
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        title: const Text('Record Official Payout / Expense', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(initialValue: sel, items: _camps.map((c) => DropdownMenuItem(value: c.title, child: Text(c.title, overflow: TextOverflow.ellipsis))).toList(), onChanged: (v) => sel = v ?? sel),
            const SizedBox(height: 8),
            TextField(controller: toC, decoration: const InputDecoration(labelText: 'Paid To / Beneficiary Purpose', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: amtC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount Disbursed (KES)', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: refC, decoration: const InputDecoration(labelText: 'M-Pesa Receipt Code', border: OutlineInputBorder())),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: kNavy, foregroundColor: kGold),
            onPressed: () {
              final v = double.tryParse(amtC.text) ?? 0;
              if (toC.text.trim().isEmpty || v <= 0) return;
              setState(() => _payouts.insert(0, (refC.text.trim(), toC.text.trim(), sel, v)));
              Navigator.pop(x);
            },
            child: const Text('Save Payout'),
          ),
        ],
      ),
    );
  }

  void _exportMatrix() {
    final b = StringBuffer('<html><body><table border="1"><tr><th>Member</th><th>Drive</th><th>Pledged</th><th>Paid</th><th>Streak & Status</th></tr>');
    for (final p in _pledges) {
      final bg = p.defaulted ? '#FFCDD2' : (p.rem == 0 ? '#C8E6C9' : '#FFF9C4');
      final st = p.defaulted ? 'DEFAULTED' : (p.rem == 0 ? 'PAID (${p.streakCount}-DRIVE STREAK)' : 'PARTIAL');
      b.write('<tr style="background:$bg"><td>${p.name}</td><td>${p.camp}</td><td>${p.amt}</td><td>${p.paid}</td><td>$st</td></tr>');
    }
    b.write('</table></body></html>');
    launchUrl(Uri.parse('data:application/vnd.ms-excel;charset=utf-8,${Uri.encodeComponent(b.toString())}'));
  }

  @override
  Widget build(BuildContext context) {
    final cats = ['CHAMA', 'WELFARE', 'CHURCH DRIVES', 'EVENTS'];
    final visibleCamps = _tab < 4 ? _camps.where((c) => c.cat == cats[_tab] && (c.title.toLowerCase().contains(_search.toLowerCase()) || c.handle.toLowerCase().contains(_search.toLowerCase()))).toList() : _camps;
    final totIn = _camps.fold<double>(0, (s, c) => s + c.raised);
    final totOut = _payouts.fold<double>(0, (s, p) => s + p.$4);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kNavy,
        title: Row(
          children: [
            ClipRRect(borderRadius: BorderRadius.circular(6), child: Image.asset('assets/logo.png', height: 32, width: 32, errorBuilder: (_, __, ___) => const Icon(Icons.handshake, color: kGold))),

            const SizedBox(width: 10),
            const Text('HARAMBEE FUNDS', style: TextStyle(color: kGold, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1)),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () => setState(() => _tab = 4),
            icon: const Icon(Icons.receipt_long, color: kGold, size: 18),
            label: const Text('Ledgers & Streaks', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
          IconButton(tooltip: _officialMode ? 'Official Mode Unlocked' : 'Unlock Official Mode', icon: Icon(_officialMode ? Icons.lock_open : Icons.lock, color: kGold), onPressed: _toggleOfficial),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(44),
          child: Row(
            children: List.generate(4, (i) {
              final active = _tab == i;
              return Expanded(
                child: InkWell(
                  onTap: () => setState(() => _tab = i),
                  child: Container(
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(border: Border(bottom: BorderSide(color: active ? kGold : Colors.transparent, width: 3))),
                    child: Text(cats[i], style: TextStyle(color: active ? kGold : Colors.white70, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_tab < 4) ...[
            TextField(
              onChanged: (v) => setState(() => _search = v),
              decoration: InputDecoration(
                hintText: 'Search drives or verified @handles (e.g. @mamalima)...',
                prefixIcon: const Icon(Icons.search, color: kNavy),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: kBorder)),
              ),
            ),
            const SizedBox(height: 14),
            for (final c in visibleCamps)
              Card(
                margin: const EdgeInsets.only(bottom: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: kBorder)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FinalStretchBadge(raised: c.raised, goal: c.goal),
                      Row(
                        children: [
                          Expanded(child: Text(c.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: kNavy))),
                          if (c.isVerified)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(12), border: Border.all(color: kGold)),
                              child: Row(children: [const Icon(Icons.verified, color: kGold, size: 14), const SizedBox(width: 4), Text(c.handle, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: kNavy))]),
                            ),
                          IconButton(tooltip: 'Copy Payment Info', icon: const Icon(Icons.copy, color: kNavy, size: 18), onPressed: () => _copyPayInfo(c)),
                          IconButton(tooltip: 'Share on WhatsApp', icon: const Icon(Icons.share, color: kGold, size: 18), onPressed: () => _shareWa(c)),
                        ],
                      ),
                      Text('${c.sub} • ${c.payTarget}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(value: (c.raised / c.goal).clamp(0, 1), minHeight: 8, backgroundColor: kBorder, color: kGold),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Raised: KES ${c.raised.toStringAsFixed(0)} / ${c.goal.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy)),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: kNavy, foregroundColor: kGold),
                            onPressed: () => _contributeModal(c),
                            child: const Text('Contribute via M-Pesa', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
          if (_tab == 4) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('Collected: KES ${totIn.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                    Text('Disbursed: KES ${totOut.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent)),
                    Text('Net: KES ${(totIn - totOut).toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy)),
                    Row(
                      children: [
                        if (_officialMode) ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: kNavy, foregroundColor: kGold), onPressed: _recordPayout, child: const Text('+ Payout')),
                        const SizedBox(width: 6),
                        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: kGold, foregroundColor: kNavy), onPressed: _exportMatrix, child: const Text('Export .xls')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SwitchListTile(title: const Text('Mask Member Phone Numbers'), value: _maskContacts, onChanged: (v) => setState(() => _maskContacts = v)),
            const Text('Member Pledges & Smart Streaks', style: TextStyle(fontWeight: FontWeight.bold, color: kNavy, fontSize: 15)),
            for (final p in _pledges)
              ListTile(
                title: Row(
                  children: [
                    Expanded(child: Text('${p.name} • ${p.camp}')),
                    MemberStreakBadge(remainingBalance: p.rem, streakCount: p.streakCount),
                  ],
                ),
                subtitle: Text('Pledged: KES ${p.amt.toStringAsFixed(0)} • Balance: KES ${p.rem.toStringAsFixed(0)}'),
                trailing: p.rem > 0
                    ? OutlinedButton(onPressed: () => _remindPledge(p), child: const Text('Remind'))
                    : const Text('PAID', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
              ),
            const Divider(),
            const Text('Live M-Pesa Receipts (Money In)', style: TextStyle(fontWeight: FontWeight.bold, color: kNavy)),
            for (final t in _txs)
              ListTile(
                leading: Icon(t.confirmed ? Icons.check_circle : Icons.hourglass_top, color: t.confirmed ? Colors.green : Colors.orange),
                title: Text('${t.name} • ${t.camp}'),
                subtitle: Text('${_mask(t.phone)} • ${t.method} • Ref: ${t.ref}'),
                trailing: t.confirmed
                    ? Text('+ KES ${t.amt.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green))
                    : TextButton(onPressed: () => setState(() => t.confirmed = true), child: const Text('Confirm PIN Paid')),
              ),
            const Divider(),
            const Text('Official Disbursements (Money Out)', style: TextStyle(fontWeight: FontWeight.bold, color: kNavy)),
            for (final o in _payouts)
              ListTile(
                leading: const Icon(Icons.outbound, color: Colors.redAccent),
                title: Text(o.$2),
                subtitle: Text('${o.$3} • Ref: ${o.$1}'),
                trailing: Text('- KES ${o.$4.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent)),
              ),
          ],
        ],
      ),
    );
  }
}
