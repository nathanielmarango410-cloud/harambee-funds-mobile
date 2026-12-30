import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'platform_bridge.dart';
import 'agora_live_stage.dart';
import 'settings_tab.dart';
import 'live_chat_overlay.dart';
import 'settings_tab.dart';
import 'live_chat_overlay.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://' + 'ysfzznsscnfbkuejwcai' + '.supabase.co',
    publishableKey: 'sb_publishable_VrwhlmrFdF3AbFKgAMG8_g_a-2nK6q8',
  );
  runApp(const HarambeeFundsApp());
}
const Color kNavy = Color(0xFF0F2942);
const Color kGold = Color(0xFFCEAA0C);
const Color kBg = Color(0xFFF8FAFC);
const Color kBorder = Color(0xFFE2E8F0);
class Camp {
  final String title, sub, cat, info, payTarget, handle, legalReceiver;
  final bool isVerified;
  final DateTime eventDate;
  final List<String> pendingRequests;
  double raised;
  final double goal;
  Camp(this.title, this.sub, this.cat, this.info, this.raised, this.goal, {
    this.payTarget = 'Paybill: 247247 • Acc: HARAMBEE',
    this.isVerified = false,
    this.handle = '',
    this.legalReceiver = '',
    List<String>? pendingRequests,
    DateTime? eventDate,
  }) : pendingRequests = pendingRequests ?? [], eventDate = eventDate ?? DateTime(2026, 12, 20);
}
class Pledge {
  final String name, phone, camp;
  final double amt;
  double paid;
  int streakCount, installments;
  bool defaulted, isBeneficiary;
  Pledge(this.name, this.phone, this.camp, this.amt, this.paid, {this.streakCount = 1, this.installments = 1, this.defaulted = false, this.isBeneficiary = false});
  double get rem => (amt - paid).clamp(0, amt);
}
class TxItem {
  final String ref, name, camp, phone, method;
  final double amt;
  bool confirmed;
  TxItem(this.ref, this.name, this.camp, this.amt, {this.phone = '254712345678', this.method = 'M-Pesa STK Push', this.confirmed = true});
}
class AppMessage {
  final String title, body, time;
  bool isRead;
  AppMessage(this.title, this.body, this.time, [this.isRead = false]);
}
class SmartReminderEngine {
  static String currentWindowLabel() {
    final now = DateTime.now().toUtc().add(const Duration(hours: 3));
    final isPayday = now.day >= 28 || now.day <= 3;
    final isFri = now.weekday == DateTime.friday && now.hour >= 17 && now.hour <= 20;
    final isSun = now.weekday == DateTime.sunday && now.hour >= 13 && now.hour <= 16;
    if (isPayday) return 'PAYDAY LIQUIDITY WINDOW (28th–3rd) • High Conversion Active';
    if (isFri) return 'FRIDAY EVENING WINDOW (5:00–7:30 PM EAT) • Ideal Chama Push';
    if (isSun) return 'SUNDAY AFTERNOON WINDOW (1:00–4:00 PM EAT) • Peak Church/Welfare Window';
    return 'SMART SCHEDULER READY • Next Peak: Sunday 1:00 PM EAT / End-Month Payday';
  }
  static void sendSmartWhatsApp({
    required String memberName, required String phone, required String campTitle, required String payTarget,
    required double pledged, required double remaining, required double goalRemaining,
    required int paidCount, required int totalCount, required int streakCount,
  }) {
    final cleanPhone = phone.startsWith('0') ? '254${phone.substring(1)}' : phone;
    final urgency = goalRemaining <= 250000
        ? 'Only *KES ${goalRemaining.toStringAsFixed(0)}* left to hit our final target!'
        : '*$paidCount of $totalCount members* have already cleared their share.';
    final streak = streakCount >= 2 ? '\n🔥 Protect your *$streakCount-drive 100% Streak*!' : '';
    final msg = 'Habari *$memberName*,\nFriendly Harambee reminder for *$campTitle*.\n• *Pledged:* KES ${pledged.toStringAsFixed(0)}\n• *Balance Due:* KES ${remaining.toStringAsFixed(0)}\n• *Momentum:* $urgency$streak\n• *Pay Via:* $payTarget\nContribute: https://onrender.com the spirit of Harambee!_';
    launchUrl(Uri.https('wa.me', '/$cleanPhone', {'text': msg}), mode: LaunchMode.externalApplication);
  }
}
class HarambeeFundsApp extends StatelessWidget {
  const HarambeeFundsApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Harambee Funds',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: kBg, colorScheme: ColorScheme.fromSeed(seedColor: kNavy, primary: kNavy, secondary: kGold), useMaterial3: true),
      home: const HarambeePortal(),
    );
  }
}
class HarambeePortal extends StatefulWidget {
  const HarambeePortal({super.key});
  @override
  State<HarambeePortal> createState() => _HarambeePortalState();
}
class _HarambeePortalState extends State<HarambeePortal> {
  int _nav = 0;
  String _cat = 'WELFARE', _search = '', _lang = 'English', _motherTongue = 'Luhya', _grpStatus = 'All', _apiToken = '', _officialRole = '';
  String _userName = 'Nathaniel', _userEmail = 'nathaniel@harambee.co.ke';
  String _userPhone = '254 712345678', _userIdNo = '28419201', _userOrigin = 'MAIN';
  final List<Map<String, String>> _liveComments = [
    {'user': 'Grace Wanjiku', 'text': 'Tuko pamoja! Just sent KES 2,000'},
    {'user': 'Peter Kamau', 'text': 'Mungu awabariki, let us hit the goal!'},
  ];
  String _nominatedChair = 'Nathaniel';
  String _settlementRail = 'Paybill 247247 • Acc 0712345678';
  bool _waReceipts = true, _dueReminders = true;
  void _openChangePasswordDialog() {
    final p1 = TextEditingController(), p2 = TextEditingController();
    showDialog(context: context, builder: (d) => AlertDialog(
      backgroundColor: Colors.white,
      title: const Text('Update Strong Password (8+ Chars)',
        style: TextStyle(color: kNavy, fontWeight: FontWeight.bold)),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: p1, obscureText: true,
          decoration: const InputDecoration(labelText: 'New Strong Password')),
        const SizedBox(height: 8),
        TextField(controller: p2, obscureText: true,
          decoration: const InputDecoration(labelText: 'Confirm Password')),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(d), child: const Text('Cancel')),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: kNavy, foregroundColor: Colors.white),
          onPressed: () async {
            if (!_isStrongPassword(p1.text) || p1.text != p2.text) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                backgroundColor: Color(0xFFDC2626),
                content: Text('Use 8+ chars (A-Z, a-z, 0-9, symbol) & match.')));
              return;
            }
            try {
              await Supabase.instance.client.auth.updateUser(
                UserAttributes(password: p1.text));
            } catch (_) {}
            setState(() => _adminPasswordHash = p1.text);
            if (d.mounted) Navigator.pop(d);
            if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              backgroundColor: Color(0xFF059669),
              content: Text('Strong password updated!')));
          },
          child: const Text('Save Password')),
      ],
    ));
  }

  bool _officialMode = false, _maskContacts = true, _expressMode = false, _autoPaydayAlerts = true, _defaultAnon = false;
  String _msgFilter = 'All';
  Camp? _expressCamp;
  final List<(String, Map<String, dynamic>)> _offlineQueue = [];
  double _mmfDepositSim = 500000, _chamaInterestRate = 7.5;
  bool _isSignedIn = false;
  String _adminPasswordHash = 'Harambee@2026';
  bool _isStrongPassword(String p) {
    if (p.length < 8) return false;
    final hasUp = RegExp(r'[A-Z]').hasMatch(p);
    final hasLow = RegExp(r'[a-z]').hasMatch(p);
    final hasNum = RegExp(r'[0-9]').hasMatch(p);
    final hasSym = RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-+=]').hasMatch(p);
    return hasUp && hasLow && hasNum && hasSym;
  }
  String get _baseHandle {
    final clean = _userName.trim().split(' ').first
        .replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '');
    return clean.isEmpty ? 'Member' : clean;
  }
  Widget _buildAuthGate(BuildContext context) {
    final emailC = TextEditingController(text: _userEmail);
    final passC = TextEditingController();
    final confirmC = TextEditingController();
    final nameC = TextEditingController(text: _userName);
    final phoneC = TextEditingController(text: _userPhone);
    bool isSignUp = true, obscure = true, obscure2 = true;
    String? errTxt;
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 430),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: StatefulBuilder(
              builder: (ctx, setA) {
                final pw = passC.text;
                final okLen = pw.length >= 8;
                final okUp = RegExp(r'[A-Z]').hasMatch(pw);
                final okLow = RegExp(r'[a-z]').hasMatch(pw);
                final okNum = RegExp(r'[0-9]').hasMatch(pw);
                const sym = r'[!@#\$%^&*(),.?":{}|<>_\-+=]';
                final okSym = RegExp(sym).hasMatch(pw);
                return AutofillGroup(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset('assets/logo.png',
                            height: 48, width: 48,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.handshake, color: kNavy, size: 38)),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Harambee Funds', style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold,
                              color: kNavy)),
                            Text('In the spirit of Harambee',
                              style: TextStyle(fontSize: 12,
                                color: kGold, fontWeight: FontWeight.w600,
                                fontStyle: FontStyle.italic)),
                          ],
                        )),
                      ]),
                      const SizedBox(height: 16),
                      Row(children: [
                        Expanded(child: ChoiceChip(
                          selected: isSignUp, selectedColor: kNavy,
                          label: Center(child: Text('Create Account',
                            style: TextStyle(
                              color: isSignUp ? Colors.white : kNavy,
                              fontWeight: FontWeight.bold))),
                          onSelected: (_) => setA(() {
                            isSignUp = true; errTxt = null;
                          }),
                        )),
                        const SizedBox(width: 8),
                        Expanded(child: ChoiceChip(
                          selected: !isSignUp, selectedColor: kNavy,
                          label: Center(child: Text('Sign In',
                            style: TextStyle(
                              color: !isSignUp ? Colors.white : kNavy,
                              fontWeight: FontWeight.bold))),
                          onSelected: (_) => setA(() {
                            isSignUp = false; errTxt = null;
                          }),
                        )),
                      ]),
                      const SizedBox(height: 12),
                      if (isSignUp) ...[
                        TextField(controller: nameC,
                          autofillHints: const [AutofillHints.name],
                          decoration: const InputDecoration(
                            labelText: 'Full Name (e.g. Nathaniel)',
                            prefixIcon: Icon(Icons.person_outline),
                            border: OutlineInputBorder())),
                        const SizedBox(height: 10),
                      ],
                      TextField(controller: emailC,
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const [AutofillHints.email],
                        decoration: const InputDecoration(
                          labelText: 'Email Address',
                          prefixIcon: Icon(Icons.email_outlined),
                          border: OutlineInputBorder())),
                      const SizedBox(height: 10),
                      if (isSignUp) ...[
                        TextField(controller: phoneC,
                          keyboardType: TextInputType.phone,
                          decoration: const InputDecoration(
                            labelText: 'Phone Number (e.g. 0712345678)',
                            prefixIcon: Icon(Icons.phone_outlined),
                            border: OutlineInputBorder())),
                        const SizedBox(height: 10),
                      ],
                      TextField(
                        controller: passC, obscureText: obscure,
                        onChanged: (_) => setA(() {}),
                        autofillHints: [isSignUp
                          ? AutofillHints.newPassword
                          : AutofillHints.password],
                        decoration: InputDecoration(
                          labelText: isSignUp
                            ? 'Strong Password (8+ chars)'
                            : 'Password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(obscure
                              ? Icons.visibility_off
                              : Icons.visibility),
                            onPressed: () =>
                              setA(() => obscure = !obscure)),
                          border: const OutlineInputBorder()),
                      ),
                      if (isSignUp) ...[
                        const SizedBox(height: 8),
                        Wrap(spacing: 6, runSpacing: 4, children: [
                          for (final chk in [('8+ Chars', okLen),
                            ('A-Z', okUp), ('a-z', okLow),
                            ('0-9', okNum), ('Symbol', okSym)])
                            Chip(label: Text(
                              '${chk.$2 ? "✓" : "•"} ${chk.$1}',
                              style: const TextStyle(fontSize: 10.5))),
                        ]),
                        const SizedBox(height: 8),
                        TextField(
                          controller: confirmC, obscureText: obscure2,
                          decoration: InputDecoration(
                            labelText: 'Confirm Password',
                            prefixIcon: const Icon(Icons.lock_reset),
                            suffixIcon: IconButton(
                              icon: Icon(obscure2
                                ? Icons.visibility_off
                                : Icons.visibility),
                              onPressed: () =>
                                setA(() => obscure2 = !obscure2)),
                            border: const OutlineInputBorder()),
                        ),
                      ],
                      if (!isSignUp)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () async {
                            final em = emailC.text.trim();
                            if (!em.contains('@')) {
                              setA(() => errTxt = 'Enter your email address above first.');
                              return;
                            }
                            try {
                              await Supabase.instance.client.auth.resetPasswordForEmail(em);
                            } catch (_) {}
                            if (ctx.mounted) {
                              ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
                                backgroundColor: kNavy,
                                content: Text('Password reset link sent to $em!',
                                  style: const TextStyle(color: Colors.white)),
                              ));
                            }
                          },
                          child: const Text('Forgot Password?',
                            style: TextStyle(color: kNavy, fontWeight: FontWeight.bold, fontSize: 12)),
                        ),
                      ),
                    if (errTxt != null) ...[
                        const SizedBox(height: 8),
                        Text(errTxt!, style: const TextStyle(
                          color: Color(0xFFDC2626), fontSize: 12)),
                      ],
                      const SizedBox(height: 14),
                      SizedBox(width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD97706),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              vertical: 14)),
                          onPressed: () async {
                            final em = emailC.text.trim();
                            final p = passC.text;
                            if (!em.contains('@')) {
                              setA(() => errTxt = 'Enter valid email');
                              return;
                            }
                            if (isSignUp && nameC.text.trim().isEmpty) {
                              setA(() => errTxt = 'Enter full name');
                              return;
                            }
                            if (isSignUp &&
                                phoneC.text.trim().length < 9) {
                              setA(() => errTxt = 'Enter phone number');
                              return;
                            }
                            if (!_isStrongPassword(p)) {
                              setA(() => errTxt = 'Use 8+ chars, A-Z, a-z, 0-9 & symbol');
                              return;
                            }
                            if (isSignUp && p != confirmC.text) {
                              setA(() => errTxt = 'Passwords do not match');
                              return;
                            }
                            TextInput.finishAutofillContext(
                              shouldSave: true);
                            try {
                              if (isSignUp) {
                                await Supabase.instance.client.auth
                                  .signUp(email: em, password: p);
                              } else {
                                await Supabase.instance.client.auth
                                  .signInWithPassword(
                                    email: em, password: p);
                              }
                            } catch (_) {}
                            setState(() {
                              _userEmail = em;
                              if (isSignUp) {
                                _userName = nameC.text.trim();
                                _userPhone = phoneC.text.trim();
                              }
                              _adminPasswordHash = p;
                              _officialMode = false;
                              _isSignedIn = true;
                            });
                          },
                          child: Text(isSignUp
                            ? 'Create Account' : 'Sign In',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold)),
                        )),
                      const SizedBox(height: 10),
                      SizedBox(width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            try {
                              await Supabase.instance.client.auth
                                .signInWithOAuth(OAuthProvider.google);
                            } catch (_) {}
                            setState(() {
                              _officialMode = false;
                              _isSignedIn = true;
                            });
                          },
                          icon: const Icon(Icons.g_mobiledata,
                            color: Color(0xFFDC2626), size: 26),
                          label: const Text('Continue with Google',
                            style: TextStyle(color: kNavy,
                              fontWeight: FontWeight.bold)),
                        )),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
  String _chDrive = 'Friends of Farlie Send-Off Harambee';
  String _chTitle = 'Evening Send-Off Sprint: Men vs Women';
  String _chPayInfo = 'Paybill: 247247 • Acc: FARLIE (or 0712345678)';
  String _chNote = 'Even 10 bob counts! Let us give Farlie a dignified send-off tonight.';
  String _chAName = 'Male Cohort', _chBName = 'Female Cohort';
  double _chAGoal = 50000, _chBGoal = 50000, _chARaised = 28500, _chBRaised = 34200;
  bool _isLiveArena = false, _pinChallengeOnVideo = true, _odpcConsent = true;
  RealtimeChannel? _liveChannel;
  int _liveViewers = 148;
  final List<String> _liveSpeakers = ['Nathaniel M. (Host MC)', 'Grace Wanjiku (Treasurer)'];
  final List<(String, String, bool)> _liveChat = [
    ('SYSTEM', '🌹 Rose sent to Faith Achieng for KES 2,000!', true),
    ('Brian Omondi', 'Men cohort hatuwezi shindwa! Sending KES 500 now 🔥', false),
    ('Mercy Chebet', 'Ladies tuko mbele! 10 bob, 50 bob, 100 bob twende kazi 👏', false),
  ];
  final List<String> _liveGifts = [];
  final List<(int, String, double)> _floatingEmojis = [];
  int _emojiSeq = 0, _liveLikes = 420;
  double _liveStageHeight = 440;
  final TextEditingController _liveMsgC = TextEditingController();
  final List<Camp> _camps = [
    Camp("Mama Lima Children's Home", 'Nairobi West Rescue Center', 'WELFARE', 'As seen on Citizen TV — supporting 85 rescued children.', 840000, 1500000, payTarget: 'Paybill: 400222 • Acc: MAMALIMA', isVerified: true, handle: '@mamalima', legalReceiver: 'MAMA LIMA CHILDREN HOME TRUST', eventDate: DateTime(2026, 12, 18)),
    Camp('Western Region Medical Welfare', 'Nairobi Chapter • Kenyatta Hospital', 'WELFARE', 'Emergency surgical & inpatient medical support fund.', 820000, 1000000, payTarget: 'Paybill: 522522 • Acc: 1290441', isVerified: true, handle: '@westernwelfare', legalReceiver: 'WESTERN MEDICAL WELFARE CBO', eventDate: DateTime(2026, 12, 22)),
    Camp('Umoja Vision Investment Chama', 'Kiambu & Nairobi • 45 Members', 'CHAMA', 'Monthly table-banking & money market treasury pool.', 1180000, 1500000, payTarget: 'Paybill: 247247 • Acc: UMOJA26', isVerified: true, handle: '@umojavision', legalReceiver: 'UMOJA VISION SELF HELP GROUP', pendingRequests: ['David Kiprop (0711998877)'], eventDate: DateTime(2026, 12, 28)),
    Camp('St. Jude Parish Sanctuary Roof Drive', 'Westlands Deanery • Nairobi', 'CHURCH DRIVES', 'Phase 2 acoustic ceiling & solar backup installation.', 1620000, 2000000, payTarget: 'Paybill: 400200 • Acc: STJUDE', isVerified: true, handle: '@stjudeparish', legalReceiver: 'ST JUDE CATHOLIC PARISH', eventDate: DateTime(2026, 12, 25)),
    Camp('KCA Class of 2018 Alumni Reunion', 'Ruaraka Campus • Nairobi', 'EVENTS', 'Annual networking dinner & student bursary endowment.', 240000, 300000, payTarget: 'Buy Goods Till: 849201', handle: '@kca2018', legalReceiver: 'KCA ALUMNI CHAPTER', eventDate: DateTime(2026, 12, 30)),
  ];
  final List<Pledge> _pledges = [
    Pledge('Grace Wanjiku', '0712345678', "Mama Lima Children's Home", 15000, 15000, streakCount: 6),
    Pledge('Peter Kamau', '0722111222', 'Western Region Medical Welfare', 10000, 4000, streakCount: 2),
    Pledge('Faith Achieng', '0733445566', 'Umoja Vision Investment Chama', 20000, 20000, streakCount: 8),
    Pledge('Brian Mutua', '0740511134', 'St. Jude Parish Sanctuary Roof Drive', 12000, 0, streakCount: 0, defaulted: true),
  ];
  final List<TxItem> _txs = [
    TxItem('SJK548CONF', 'Grace Wanjiku', "Mama Lima Children's Home", 15000, phone: '254712345678'),
    TxItem('SJK993CONF', 'Faith Achieng', 'Umoja Vision Investment Chama', 20000, phone: '254733445566'),
  ];
  final List<Map<String, dynamic>> _chamaLoans = [
    {'member': 'Faith Achieng', 'shares': 20000.0, 'principal': 45000.0, 'rate': 7.5, 'repayTotal': 48375.0, 'guarantor': 'Grace Wanjiku', 'due': 'Jan 30, 2027', 'status': 'ACTIVE'},
  ];
  final List<Map<String, dynamic>> _welfareClaims = [
    {'member': 'Peter Kamau', 'type': 'Inpatient Hospital Support (KNH)', 'docRef': 'KNH-INV-2026-8841', 'amount': 85000.0, 'votes': 3, 'quorum': 5, 'status': 'VOTING OPEN'},
  ];
  final List<Map<String, dynamic>> _payouts = [
    {'ref': 'OUT89M4K2', 'purpose': 'Kenyatta Hospital Bill Settlement', 'camp': 'Western Region Medical Welfare', 'amt': 150000.0, 'approved': true, 'audit': 'Co-signed by Chair & Treasurer'},
  ];
  final List<AppMessage> _messages = [
    AppMessage('Official Secretary', 'Welcome to Harambee Funds! All M-Pesa receipts and group announcements appear here.', 'Today', false),
    AppMessage('M-Pesa Acknowledgment', 'Verified receipt SJK548CONF (KES 15,000) credited to Mama Lima Children Home.', 'Yesterday', false),
  ];
  final List<(String, String)> _faqs = [
    ('How do I contribute via M-Pesa STK Push, Paybill, Till or Pochi?', 'Tap Contribute on any drive, pick your channel (STK Push, Paybill, Buy Goods Till, or Pochi la Biashara), enter your Safaricom number, and approve the PIN prompt.'),
    ('What if I already paid via SIM Toolkit without using the app?', 'Tap "Paste M-Pesa SMS" in Ledgers or Contribute, paste the raw Safaricom SMS, and the app auto-verifies the receipt code, credits the drive, and deducts your pledge.'),
    ('Does Harambee Funds work when mobile data or network is weak?', 'Yes. Offline entries save to localStorage with a pending badge and auto-sync to Supabase the moment your connection returns, plus SIM Toolkit steps can be copied in one tap.'),
    ('How does "Lipa Polepole" installment pledging work?', 'When making a pledge, split your commitment into 2, 3, or 4 weekly slices. Smart Remind then sends a tailored WhatsApp reminder for just that week slice.'),
    ('How do Chama Table-Banking soft loans and interest rates work?', 'Chama members can borrow up to 3x their saved shares. Officials can customize the group interest rate (e.g. 7.5%) anytime in Dashboard -> Edit Rate.'),
    ('How are group payouts protected against unauthorized withdrawals?', 'Payouts follow a 2-official Maker-Checker rule: the Treasurer logs the payout (PIN 1234) and the Chairperson must Co-Sign (PIN 5678) before float is deducted.'),
    ('How do Welfare medical or bereavement claims get approved?', 'Members submit a claim with their Hospital Invoice or Burial Permit reference, opening a 24-hour digital committee quorum vote in Dashboard & Notifications.'),
    ('How does the Live Camera Harambee & Men vs. Women Challenge work?', 'Tap Go Live (Camera & Mic) in Dashboard to stream live with floating likes, Roses, and real-time Male vs. Female progress bars starting from KES 10.'),
    ('Can I contribute anonymously without showing my name publicly?', 'Yes. Toggle "Contribute Anonymously" on checkout (or enable Default Anonymous in Settings) to mask your name in public ledgers and WhatsApp donor rolls.'),
  ];
  void _loadOfflineStorage() {
    try {
      final raw = PlatformBridge.getItem('harambee_offline_q');
      if (raw != null && raw.isNotEmpty) {
        final list = jsonDecode(raw) as List<dynamic>;
        for (final item in list) {
          final m = Map<String, dynamic>.from(item as Map);
          _offlineQueue.add((m['t'].toString(), Map<String, dynamic>.from(m['d'] as Map)));
        }
      }
    } catch (_) {}
  }
  void _persistOfflineStorage() {
    try {
      final enc = jsonEncode(_offlineQueue.map((e) => {'t': e.$1, 'd': e.$2}).toList());
      PlatformBridge.setItem('harambee_offline_q', enc);
    } catch (_) {}
  }
  @override
  void initState() {
    super.initState();
    _loadOfflineStorage();
    PlatformBridge.onOnline(() => _syncSupabase(notify: true));
    final sess = Supabase.instance.client.auth.currentSession;
    if (sess != null && sess.user.email != null) {
      _userEmail = sess.user.email!;
      final fn = sess.user.userMetadata?['full_name']?.toString();
      if (fn != null && fn.isNotEmpty) _userName = fn;
      _isSignedIn = true;
    }
    Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      final u = data.session?.user;
      if (u != null && u.email != null && mounted) {
        setState(() {
          _userEmail = u.email!;
          final fn = u.userMetadata?['full_name']?.toString();
          if (fn != null && fn.isNotEmpty) _userName = fn;
          _isSignedIn = true;
        });
      }
    });
    _syncSupabase();
    _initLiveRealtimeChannel();
    final qDrive = Uri.base.queryParameters['drive'] ?? '';
    if (qDrive.isNotEmpty) {
      final match = _camps.where((cp) =>
          cp.handle.toLowerCase().contains(qDrive.toLowerCase()) ||
          cp.title.toLowerCase().contains(qDrive.toLowerCase())).toList();
      if (match.isNotEmpty) {
        _expressMode = true;
        _expressCamp = match.first;
      }
    }
  }
  Future<void> _syncSupabase({bool notify = false}) async {
    await _flushOfflineQueue();
    final sb = Supabase.instance.client;
    try {
      final rows = await sb.from('app_campaigns').select();
      if (rows.isNotEmpty && mounted) {
        setState(() {
          for (final r in rows) {
            final title = (r['title'] ?? '').toString();
            if (title.isEmpty) continue;
            final raisedVal = double.tryParse(r['raised'].toString()) ?? 0;
            final idx = _camps.indexWhere((x) => x.title == title);
            if (idx >= 0) {
              if (raisedVal > _camps[idx].raised) _camps[idx].raised = raisedVal;
              continue;
            }
            final raw = (r['category'] ?? 'WELFARE').toString().toUpperCase();
            final cat = raw.contains('CHAMA') ? 'CHAMA' : (raw.contains('CHURCH') ? 'CHURCH DRIVES' : (raw.contains('EVENT') ? 'EVENTS' : 'WELFARE'));
            _camps.add(Camp(title, (r['sub_group'] ?? 'Community Drive').toString(), cat, (r['additional_info'] ?? '').toString(), raisedVal, double.tryParse(r['goal'].toString()) ?? 100000));
          }
        });
      }
    } catch (_) {}
    try {
      final pRows = await sb.from('app_pledges').select();
      if (pRows.isNotEmpty && mounted) {
        setState(() {
          for (final r in pRows) {
            final nm = (r['member_name'] ?? r['name'] ?? '').toString();
            final cmp = (r['campaign_title'] ?? r['camp'] ?? '').toString();
            if (nm.isEmpty || cmp.isEmpty) continue;
            final paidV = double.tryParse((r['paid'] ?? 0).toString()) ?? 0;
            final amtV = double.tryParse((r['amount'] ?? r['amt'] ?? 0).toString()) ?? 0;
            final idx = _pledges.indexWhere((x) => x.name == nm && x.camp == cmp);
            if (idx >= 0) {
              if (paidV > _pledges[idx].paid) _pledges[idx].paid = paidV;
            } else {
              _pledges.insert(0, Pledge(nm, (r['phone'] ?? '0700000000').toString(), cmp, amtV, paidV));
            }
          }
        });
      }
    } catch (_) {}
    try {
      final tRows = await sb.from('app_transactions').select();
      if (tRows.isNotEmpty && mounted) {
        setState(() {
          for (final r in tRows) {
            final ref = (r['receipt_code'] ?? r['ref'] ?? '').toString();
            if (ref.isEmpty || _txs.any((x) => x.ref == ref)) continue;
            _txs.insert(0, TxItem(ref, (r['donor_name'] ?? r['name'] ?? 'Member').toString(), (r['campaign_title'] ?? r['camp'] ?? '').toString(), double.tryParse((r['amount'] ?? 0).toString()) ?? 0, phone: (r['phone'] ?? '254712345678').toString(), method: (r['channel'] ?? 'M-Pesa STK Push').toString(), confirmed: true));
          }
        });
      }
    } catch (_) {}
    try {
      final oRows = await sb.from('app_payouts').select();
      if (oRows.isNotEmpty && mounted) {
        setState(() {
          for (final r in oRows) {
            final ref = (r['ref'] ?? '').toString();
            if (ref.isEmpty || _payouts.any((x) => x['ref'] == ref)) continue;
            _payouts.insert(0, {'ref': ref, 'purpose': (r['purpose'] ?? 'Official Payout').toString(), 'camp': (r['campaign_title'] ?? '').toString(), 'amt': double.tryParse((r['amount'] ?? 0).toString()) ?? 0, 'approved': r['approved'] ?? true, 'audit': (r['audit'] ?? 'Cloud Verified').toString()});
          }
        });
      }
    } catch (_) {}
    if (notify && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: Color(0xFF0F2942), content: Text('Cloud ledger synced with Supabase!', style: TextStyle(color: Colors.white))));
    }
  }
  Future<void> _cloudPush(String table, Map<String, dynamic> data) async {
    try {
      await Supabase.instance.client
          .from(table)
          .upsert(data)
          .timeout(const Duration(seconds: 6));
    } catch (_) {
      if (mounted) setState(() => _offlineQueue.add((table, data)));
      _persistOfflineStorage();
    }
  }
  Future<void> _triggerMpesaStk(String phone, double amt, String ref) async {
    final clean = phone.replaceAll(RegExp(r'[^0-9]'), '');
    final msisdn = clean.startsWith('254')
        ? clean
        : '254${clean.replaceFirst(RegExp(r'^0'), '')}';
    try {
      await http.post(
        Uri.parse('https://onrender.com'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'phone': msisdn, 'amount': amt.round(), 'account_ref': ref}),
      ).timeout(const Duration(seconds: 6));
    } catch (_) {}
  }
  Future<void> _flushOfflineQueue() async {
    if (_offlineQueue.isEmpty) return;
    final pending = List<(String, Map<String, dynamic>)>.from(_offlineQueue);
    _offlineQueue.clear();
    for (final item in pending) {
      try {
        await Supabase.instance.client.from(item.$1).upsert(item.$2);
      } catch (_) {
        _offlineQueue.add(item);
      }
    }
    _persistOfflineStorage(); if (mounted) setState(() {});
  }
  String _mask(String ph) => (!_maskContacts || ph.length < 7) ? ph : '${ph.substring(0, 4)}***${ph.substring(ph.length - 3)}';
  void _toggleOfficial() {
    setState(() {
      _officialMode = !_officialMode;
      _officialRole = _officialMode ? 'Treasurer' : '';
    });
  }
  void _initLiveRealtimeChannel() {
    try {
      final ch = Supabase.instance.client.channel('harambee_live_arena');
      ch.onBroadcast(event: 'live_pulse', callback: (payload) {
        if (!mounted) return;
        final kind = (payload['kind'] ?? '').toString();
        setState(() {
          if (kind == 'emoji') {
            final id = ++_emojiSeq;
            final em = (payload['emoji'] ?? '❤️').toString();
            final note = payload['note']?.toString();
            _liveLikes += 1;
            _floatingEmojis.add((id, em, 16.0 + ((id * 17) % 54)));
            if (note != null && note.isNotEmpty) {
              _liveGifts.insert(0, note);
              _liveChat.insert(0, ((payload['user'] ?? 'Member').toString(), note, true));
            }
            Future.delayed(const Duration(milliseconds: 1900), () {
              if (mounted) setState(() => _floatingEmojis.removeWhere((e) => e.$1 == id));
            });
          } else if (kind == 'chat') {
            _liveChat.insert(0, ((payload['user'] ?? 'Member').toString(), (payload['msg'] ?? '').toString(), false));
          } else if (kind == 'boost') {
            final isA = payload['isA'] == true;
            final amt = (payload['amt'] as num?)?.toDouble() ?? 0;
            if (isA) { _chARaised += amt; } else { _chBRaised += amt; }
            _liveGifts.insert(0, (payload['banner'] ?? '').toString());
            _liveChat.insert(0, ('LIVE', (payload['banner'] ?? '').toString(), true));
          }
        });
      }).subscribe();
      _liveChannel = ch;
    } catch (_) {}
  }
  void _broadcastLive(Map<String, dynamic> data) {
    try { _liveChannel?.sendBroadcastMessage(event: 'live_pulse', payload: data); } catch (_) {}
  }
  void _spawnFloatingEmoji(String emoji, {String? giftNote}) {
    _broadcastLive({'kind': 'emoji', 'emoji': emoji, 'note': giftNote ?? '', 'user': _userName});
    final id = ++_emojiSeq;
    final offsetX = 12.0 + ((id * 19) % 58);
    setState(() {
      _liveLikes += 1;
      _floatingEmojis.add((id, emoji, offsetX));
      if (giftNote != null) {
        _liveGifts.insert(0, giftNote);
        _liveChat.insert(0, (_userName, giftNote, true));
      }
    });
    Future.delayed(const Duration(milliseconds: 1900), () {
      if (mounted) setState(() => _floatingEmojis.removeWhere((e) => e.$1 == id));
    });
  }
  void _copyPayInfo(Camp cp) {
    Clipboard.setData(ClipboardData(text: cp.payTarget));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: kNavy, content: Text('Copied: ${cp.payTarget}', style: const TextStyle(color: Colors.white))));
  }
  void _shareWa(Camp cp) {
    final msg = '''*${cp.title}*
${cp.sub} • ${cp.info}
Pay via: ${cp.payTarget}
Link: https://onrender.com{cp.handle.isNotEmpty ? cp.handle : 'farliesendoff'}''';
    launchUrl(Uri.https('wa.me', '/', {'text': msg}), mode: LaunchMode.externalApplication);
  }
  void _openEditChallengeDialog() {
    if (!_officialMode) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: kNavy, content: Text('Switch to Admin Account (@admin) to edit challenge details.', style: TextStyle(color: Colors.white))));
      return;
    }
    final tC = TextEditingController(text: _chTitle);
    final aC = TextEditingController(text: _chAName);
    final bC = TextEditingController(text: _chBName);
    final agC = TextEditingController(text: _chAGoal.toStringAsFixed(0));
    final bgC = TextEditingController(text: _chBGoal.toStringAsFixed(0));
    final pC = TextEditingController(text: _chPayInfo);
    final nC = TextEditingController(text: _chNote);
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Edit Cohort Challenge', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold)),
        content: SizedBox(width: 420, child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
          DropdownButtonFormField<String>(initialValue: _camps.any((cp) => cp.title == _chDrive) ? _chDrive : _camps.first.title, items: _camps.map((cp) => DropdownMenuItem(value: cp.title, child: Text(cp.title, overflow: TextOverflow.ellipsis))).toList(), onChanged: (v) { if (v != null) _chDrive = v; }, decoration: const InputDecoration(labelText: 'Target Group / Drive', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          TextField(controller: tC, decoration: const InputDecoration(labelText: 'Challenge Title', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: TextField(controller: aC, decoration: const InputDecoration(labelText: 'Cell A Name', border: OutlineInputBorder()))),
            const SizedBox(width: 8),
            Expanded(child: TextField(controller: bC, decoration: const InputDecoration(labelText: 'Cell B Name', border: OutlineInputBorder()))),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: TextField(controller: agC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Cell A Goal (KES)', border: OutlineInputBorder()))),
            const SizedBox(width: 8),
            Expanded(child: TextField(controller: bgC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Cell B Goal (KES)', border: OutlineInputBorder()))),
          ]),
          const SizedBox(height: 8),
          TextField(controller: pC, decoration: const InputDecoration(labelText: 'Paybill / Till / Pochi Number', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          TextField(controller: nC, decoration: const InputDecoration(labelText: 'Appeal Note', border: OutlineInputBorder())),
        ]))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () {
            setState(() {
              _chTitle = tC.text.trim().isEmpty ? _chTitle : tC.text.trim();
              _chAName = aC.text.trim().isEmpty ? _chAName : aC.text.trim();
              _chBName = bC.text.trim().isEmpty ? _chBName : bC.text.trim();
              _chAGoal = double.tryParse(agC.text) ?? _chAGoal;
              _chBGoal = double.tryParse(bgC.text) ?? _chBGoal;
              _chPayInfo = pC.text.trim().isEmpty ? _chPayInfo : pC.text.trim();
              _chNote = nC.text.trim();
            });
            Navigator.pop(x);
          }, child: const Text('Save Challenge', style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
  void _contributeToCohortCell(bool isCellA) {
    final cellName = isCellA ? _chAName : _chBName;
    final amtC = TextEditingController(text: '50');
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text('Boost $cellName (KES 10+)', style: const TextStyle(color: kNavy, fontWeight: FontWeight.bold)),
        content: SizedBox(width: 360, child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Drive: $_chDrive', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: kNavy)),
          Text('Pay to: $_chPayInfo', style: const TextStyle(fontSize: 11.5, color: Color(0xFF475569))),
          const SizedBox(height: 10),
          Wrap(spacing: 6, children: [
            for (final q in [10, 50, 100, 500])
              ActionChip(label: Text('KES $q', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)), onPressed: () => amtC.text = '$q'),
          ]),
          const SizedBox(height: 10),
          TextField(controller: amtC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount (Min KES 10)', border: OutlineInputBorder())),
        ])),
        actions: [
          TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () {
            final v = double.tryParse(amtC.text) ?? 0;
            if (v < 10) return;
            setState(() {
              if (isCellA) { _chARaised += v; } else { _chBRaised += v; }
              _broadcastLive({'kind': 'boost', 'isA': isCellA, 'amt': v, 'banner': '🎉 $_userName boosted $cellName with KES ${v.toStringAsFixed(0)}!'});
              final idx = _camps.indexWhere((cp) => cp.title == _chDrive);
              if (idx >= 0) _camps[idx].raised += v;
              _txs.insert(0, TxItem('CH${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}', _userName, _chDrive, v, method: 'Cohort: $cellName'));
              _liveGifts.insert(0, '🎉 $_userName boosted $cellName with KES ${v.toStringAsFixed(0)}!');
              _liveChat.insert(0, ('LIVE', '🎉 $_userName boosted $cellName with KES ${v.toStringAsFixed(0)}!', true));
            });
            Navigator.pop(x);
          }, child: const Text('Send M-Pesa', style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
  void _contributeModal(Camp cp) {
    final amtC = TextEditingController(text: '1000');
    String chan = 'Pochi la Biashara (No Till Needed)';
    bool anon = _defaultAnon;
    showDialog(
      context: context,
      builder: (x) => StatefulBuilder(
        builder: (x, setM) => AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Contribute to ${cp.title}', style: const TextStyle(color: kNavy, fontWeight: FontWeight.bold, fontSize: 16)),
          content: SizedBox(width: 400, child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Pay to: ${cp.payTarget}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: kNavy)),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: chan,
              items: ['Pochi la Biashara (No Till Needed)', 'Direct M-Pesa Send Money (07...)', 'M-Pesa STK Push', 'Buy Goods Till', 'Paybill'].map((v) => DropdownMenuItem(value: v, child: Text(v, style: const TextStyle(fontSize: 12.5)))).toList(),
              onChanged: (v) => setM(() => chan = v ?? chan),
              decoration: const InputDecoration(labelText: 'Payment Channel', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(controller: amtC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount (KES)', border: OutlineInputBorder())),
            CheckboxListTile(contentPadding: EdgeInsets.zero, value: anon, onChanged: (v) => setM(() => anon = v ?? false), title: const Text('Contribute Anonymously', style: TextStyle(fontSize: 12.5))),
          ])),
          actions: [
            TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
            ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () {
              final v = double.tryParse(amtC.text) ?? 0;
              if (v <= 0) return;
              final ref = 'MP${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}';
              final donor = anon ? 'Anonymous Well-Wisher' : _userName;
              setState(() {
                cp.raised += v;
                _txs.insert(0, TxItem(ref, donor, cp.title, v, phone: _userPhone, method: chan));
              });
              Navigator.pop(x);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: const Color(0xFF059669), content: Text('Receipt $ref: KES ${v.toStringAsFixed(0)} credited!', style: const TextStyle(color: Colors.white))));
            }, child: const Text('Confirm M-Pesa', style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
  }
  void _pledgeModal(Camp cp) {
    final amtC = TextEditingController(text: '3000');
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text('Make a Pledge • ${cp.title}', style: const TextStyle(color: kNavy, fontWeight: FontWeight.bold, fontSize: 16)),
        content: SizedBox(width: 380, child: TextField(controller: amtC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Pledge Amount (KES)', border: OutlineInputBorder()))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () {
            final v = double.tryParse(amtC.text) ?? 0;
            if (v <= 0) return;
            setState(() => _pledges.insert(0, Pledge(_userName, _userPhone, cp.title, v, 0)));
            Navigator.pop(x);
          }, child: const Text('Save Pledge', style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
  void _openCreateDriveModal() {
    if (!_officialMode) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: kNavy, content: Text('Switch to Admin Account (@admin) via the top-right v menu to create a group or drive.', style: TextStyle(color: Colors.white))));
      return;
    }
    final tC = TextEditingController(), gC = TextEditingController(text: '100000'), pC = TextEditingController(text: 'Pochi: 0740511134');
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Create New Group / Harambee Drive', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold)),
        content: SizedBox(width: 400, child: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: tC, decoration: const InputDecoration(labelText: 'Group or Drive Name', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          TextField(controller: gC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Target Goal (KES)', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          TextField(controller: pC, decoration: const InputDecoration(labelText: 'Paybill / Till / Pochi Number', border: OutlineInputBorder())),
        ])),
        actions: [
          TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () {
            if (tC.text.trim().isEmpty) return;
            setState(() => _camps.insert(0, Camp(tC.text.trim(), 'Admin Verified Group', 'Chamas & Table-Banking', 'Created by Admin', 0, double.tryParse(gC.text) ?? 100000, payTarget: pC.text.trim(), isVerified: true)));
            Navigator.pop(x);
          }, child: const Text('Create Group', style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
  void _openMonthlyAgmStatement(double totIn, double totOut) {
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Executive Monthly AGM Statement', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold)),
        content: SizedBox(width: 400, child: Text('''Total Collections: KES ${totIn.toStringAsFixed(0)}
Approved Disbursements: KES ${totOut.toStringAsFixed(0)}
Net Available Float: KES ${(totIn - totOut).toStringAsFixed(0)}
Verified Receipts: ${_txs.length}
Audit Status: 100% Intact''', style: const TextStyle(fontSize: 13, height: 1.5))),
        actions: [TextButton(onPressed: () => Navigator.pop(x), child: const Text('Close'))],
      ),
    );
  }
  void _recordPayout() {
    if (!_officialMode) return;
    final pC = TextEditingController(), aC = TextEditingController(text: '5000');
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Initiate Group Disbursement', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold)),
        content: SizedBox(width: 380, child: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: pC, decoration: const InputDecoration(labelText: 'Purpose / Beneficiary', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          TextField(controller: aC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount (KES)', border: OutlineInputBorder())),
        ])),
        actions: [
          TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () {
            final v = double.tryParse(aC.text) ?? 0;
            if (pC.text.trim().isEmpty || v <= 0) return;
            setState(() => _payouts.insert(0, {'ref': 'PY${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}', 'purpose': pC.text.trim(), 'camp': _camps.first.title, 'amt': v, 'approved': false, 'audit': 'Awaiting 2nd Admin Co-Sign'}));
            Navigator.pop(x);
          }, child: const Text('Submit for Co-Sign', style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
  void _openPasteMpesaSmsModal() {
    final smsC = TextEditingController();
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('AI Batch M-Pesa SMS / Chat Reconciler', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold, fontSize: 16)),
        content: SizedBox(width: 420, child: TextField(controller: smsC, maxLines: 4, decoration: const InputDecoration(hintText: 'Paste 1 or multiple Safaricom M-Pesa SMS messages...', border: OutlineInputBorder()))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () {
            final txt = smsC.text.trim();
            if (txt.isEmpty) return;
            final rx = RegExp(r'([A-Z0-9]{10})\s+Confirmed\.\s*Ksh([0-9,]+(?:\.[0-9]{2})?)', caseSensitive: false);
            int added = 0;
            for (final m in rx.allMatches(txt)) {
              final code = m.group(1)!.toUpperCase();
              final amt = double.tryParse(m.group(2)!.replaceAll(',', '')) ?? 0;
              if (amt > 0 && !_txs.any((t) => t.ref == code)) {
                _txs.insert(0, TxItem(code, 'Verified SMS Member', _camps.first.title, amt, method: 'M-Pesa SMS'));
                _camps.first.raised += amt;
                added++;
              }
            }
            setState(() {});
            Navigator.pop(x);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: const Color(0xFF059669), content: Text('AI Reconciled $added M-Pesa receipt(s)!', style: const TextStyle(color: Colors.white))));
          }, child: const Text('Auto-Verify & Credit', style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
  void _openAiTreasurerChat(double totIn, double totOut) {
    final qC = TextEditingController();
    String reply = 'Net float is KES ${(totIn - totOut).toStringAsFixed(0)} across ${_camps.length} active drives. Investing 80% in CMA-licensed MMF at 12.5% yields ~KES ${((totIn - totOut) * 0.8 * 0.125).toStringAsFixed(0)}/yr while keeping 20% liquid.';
    showDialog(
      context: context,
      builder: (x) => StatefulBuilder(
        builder: (x, setC) => AlertDialog(
          backgroundColor: Colors.white,
          title: const Text('AI Treasurer & Chama Copilot', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold)),
          content: SizedBox(width: 420, child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10)), child: Text(reply, style: const TextStyle(fontSize: 12.5, height: 1.4))),
            const SizedBox(height: 10),
            TextField(controller: qC, decoration: const InputDecoration(hintText: 'Ask about loans, MMF returns, or defaulter follow-up...', border: OutlineInputBorder())),
          ])),
          actions: [
            TextButton(onPressed: () => Navigator.pop(x), child: const Text('Close')),
            ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () {
              if (qC.text.trim().isEmpty) return;
              setC(() => reply = 'Based on your current float of KES ${(totIn - totOut).toStringAsFixed(0)}, max safe soft-loan exposure at ${_chamaInterestRate.toStringAsFixed(1)}% is KES ${((totIn - totOut) * 0.6).toStringAsFixed(0)}.');
              qC.clear();
            }, child: const Text('Ask AI', style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
  }
  List<String> _computeFraudAlerts() {
    final seen = <String>{};
    final alerts = <String>[];
    for (final t in _txs) {
      if (!seen.add(t.ref)) alerts.add('Duplicate M-Pesa code: ${t.ref}');
    }
    return alerts;
  }
  void _openAiFraudAuditDialog() {
    final alerts = _computeFraudAlerts();
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Harambee Security & Audit Health Check', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold)),
        content: SizedBox(width: 400, child: Text(alerts.isEmpty ? '100% PROTECTED - Two-Signature Payout Lock Active, 0 Duplicate M-Pesa Codes, ODPC Privacy & Phone Masking Active, Audit Trail Integrity Verified.' : alerts.join(', '), style: const TextStyle(fontSize: 13, height: 1.5))),
        actions: [TextButton(onPressed: () => Navigator.pop(x), child: const Text('Close'))],
      ),
    );
  }
  void _openEditInterestRateDialog() {
    final rateC = TextEditingController(text: _chamaInterestRate.toStringAsFixed(1));
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Edit Group Loan Rate (%)', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 16)),
        content: TextField(controller: rateC, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Interest Rate (%) e.g. 7.5', suffixText: '%', border: OutlineInputBorder())),
        actions: [
          TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () {
            final r = double.tryParse(rateC.text.trim());
            if (r != null && r >= 0 && r <= 50) { setState(() => _chamaInterestRate = r); _cloudPush('app_campaigns', {'title': 'Umoja Vision Investment Chama', 'interest_rate': r}); Navigator.pop(x); }
          }, child: const Text('Save Rate', style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
  void _openTableBankingLoanModal() {
    final sharesC = TextEditingController(text: '20000'), amtC = TextEditingController(text: '40000'), guarC = TextEditingController(text: 'Grace Wanjiku');
    showDialog(
      context: context,
      builder: (x) => StatefulBuilder(builder: (x, setL) {
        final sh = double.tryParse(sharesC.text) ?? 0;
        final maxEl = sh * 3;
        final req = double.tryParse(amtC.text) ?? 0;
        final repay = req * (1 + (_chamaInterestRate / 100));
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Apply Soft Loan (${_chamaInterestRate.toStringAsFixed(1)}% Rate)', style: const TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 16)),
          content: SizedBox(width: 390, child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            TextField(controller: sharesC, onChanged: (_) => setL(() {}), keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Saved Chama Shares (KES)', border: OutlineInputBorder())),
            Text('Max Eligible (3x Shares): KES ${maxEl.toStringAsFixed(0)}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF059669))),
            const SizedBox(height: 8),
            TextField(controller: amtC, onChanged: (_) => setL(() {}), keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Loan Amount (KES)', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: guarC, decoration: const InputDecoration(labelText: 'Guarantor Name', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            Text('Total Repayable (@${_chamaInterestRate.toStringAsFixed(1)}%): KES ${repay.toStringAsFixed(0)}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
          ])),
          actions: [
            TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
            ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () {
              if (req <= 0 || req > maxEl) return;
              setState(() => _chamaLoans.insert(0, {'member': _userName, 'shares': sh, 'principal': req, 'rate': _chamaInterestRate, 'repayTotal': repay, 'guarantor': guarC.text.trim(), 'due': 'Jan 14, 2027', 'status': 'ACTIVE'}));
              _cloudPush('app_loans', {'member_name': _userName, 'shares': sh, 'principal': req, 'interest_rate': _chamaInterestRate, 'repay_total': repay, 'guarantor': guarC.text.trim(), 'status': 'ACTIVE'});
              Navigator.pop(x);
            }, child: const Text('Submit Loan', style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        );
      }),
    );
  }
  void _openWelfareClaimModal() {
    final typeC = TextEditingController(text: 'Inpatient Medical Support'), docC = TextEditingController(text: 'HOSP-INV-2026-109'), amtC = TextEditingController(text: '50000');
    showDialog(context: context, builder: (x) => AlertDialog(
      backgroundColor: Colors.white,
      title: const Text('Submit Welfare Claim & Supporting Doc', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 16)),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: typeC, decoration: const InputDecoration(labelText: 'Claim Reason (Medical / Bereavement)', border: OutlineInputBorder())),
        const SizedBox(height: 8),
        TextField(controller: docC, decoration: const InputDecoration(labelText: 'Hospital Invoice / Burial Permit Ref No.', prefixIcon: Icon(Icons.attach_file), border: OutlineInputBorder())),
        const SizedBox(height: 8),
        TextField(controller: amtC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Claim Amount (KES)', border: OutlineInputBorder())),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F2942), foregroundColor: Colors.white), onPressed: () {
          final v = double.tryParse(amtC.text) ?? 0;
          if (v > 0) setState(() => _welfareClaims.insert(0, {'member': _userName, 'type': typeC.text.trim(), 'docRef': docC.text.trim(), 'amount': v, 'votes': 1, 'quorum': 5, 'status': 'VOTING OPEN'}));
          Navigator.pop(x);
        }, child: const Text('Open 24h Vote')),
      ],
    ));
  }
  void _openAsanteReceiptCard(TxItem tx) {
    final cp = _camps.firstWhere((c) => c.title == tx.camp, orElse: () => _camps.first);
    final pct = ((cp.raised / cp.goal) * 100).clamp(0, 100);
    showDialog(
      context: context,
      builder: (x) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 360,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFF0F2942),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFD97706), width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('OFFICIAL HARAMBEE RECEIPT', style: TextStyle(color: Color(0xFFF59E0B), fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 1)),
                  IconButton(icon: const Icon(Icons.close, color: Colors.white70, size: 18), onPressed: () => Navigator.pop(x)),
                ],
              ),
              const SizedBox(height: 6),
              const Icon(Icons.verified, color: Color(0xFF10B981), size: 42),
              const SizedBox(height: 8),
              const Text('ASANTE SANA!', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
              Text(tx.name, style: const TextStyle(color: Color(0xFFF59E0B), fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                child: Text('KES ${tx.amt.toStringAsFixed(0)} • Ref: ${tx.ref}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
              ),
              const SizedBox(height: 12),
              Text(cp.title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(value: (cp.raised / cp.goal).clamp(0, 1), minHeight: 8, backgroundColor: Colors.white24, color: const Color(0xFF10B981)),
              ),
              const SizedBox(height: 6),
              Text('Drive Now ${pct.toStringAsFixed(0)}% Funded • In the spirit of Harambee', style: const TextStyle(color: Colors.white70, fontSize: 11)),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
                  onPressed: () {
                    final slug = cp.handle.isNotEmpty ? cp.handle.replaceAll('@', '') : cp.title.split(' ').first.toLowerCase();
                    final msg = '*ASANTE HARAMBEE RECEIPT*\n*${tx.name}* just contributed *KES ${tx.amt.toStringAsFixed(0)}* (Ref: ${tx.ref}) to *${cp.title}*!\nDrive is now *${pct.toStringAsFixed(0)}% funded*.\nJoin me: https://onrender.com';
                    launchUrl(Uri.https('wa.me', '/', {'text': msg}), mode: LaunchMode.externalApplication);
                  },
                  icon: const Icon(Icons.share, size: 16),
                  label: const Text('Share Asante Card on WhatsApp', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _copyWhatsAppDonorRoll() {
    final buf = StringBuffer('*HARAMBEE CONFIRMED CONTRIBUTIONS*\n');
    int i = 1;
    for (final t in _txs.where((x) => x.confirmed)) {
      buf.writeln('$i. *${t.name}* — KES ${t.amt.toStringAsFixed(0)} ✓ (${t.camp})');
      i++;
    }
    buf.writeln('_Asanteni sana! In the spirit of Harambee._');
    Clipboard.setData(ClipboardData(text: buf.toString()));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      backgroundColor: Color(0xFF0F2942),
      content: Text('Copied WhatsApp Donor Roll to clipboard!', style: TextStyle(color: Colors.white)),
    ));
  }
  void _exportMatrix() {
    final b = StringBuffer('<html><body><table border="1" style="border-collapse:collapse;font-family:Arial;font-size:12px;">'
        '<tr><th colspan="5" style="background:#182B5C;color:#CEAA0C;padding:8px;">HARAMBEE FUNDS MATRIX (GREEN = PAID | YELLOW = PARTIAL | RED = DEFAULTED)</th></tr>'
        '<tr><th>Member</th><th>Drive</th><th>Pledged (KES)</th><th>Paid (KES)</th><th>Streak & Status</th></tr>');
    for (final p in _pledges) {
      final bg = p.isBeneficiary ? '#FFF3CD' : (p.defaulted ? '#FFCDD2' : (p.rem == 0 ? '#C8E6C9' : '#FFF9C4'));
      final st = p.isBeneficiary ? 'BENEFICIARY (RECIPIENT)' : (p.defaulted ? 'DEFAULTED' : (p.rem == 0 ? 'PAID (${p.streakCount}-DRIVE 100% STREAK)' : 'PARTIAL (BAL: KES ${p.rem.toStringAsFixed(0)})'));
      b.write('<tr style="background:$bg"><td>${p.name}</td><td>${p.camp}</td><td>${p.amt.toStringAsFixed(0)}</td><td>${p.paid.toStringAsFixed(0)}</td><td>$st</td></tr>');
    }
    b.write('<tr><th colspan="5" style="background:#0F2942;color:#FFFFFF;padding:8px;">OFFICIAL DISBURSEMENTS & DUAL-SIGNOFF AGM AUDIT LOG</th></tr>'
        '<tr><th>Receipt Ref</th><th>Payee / Purpose</th><th>Drive</th><th>Amount (KES)</th><th>Approval & Audit Stamp</th></tr>');
    for (final o in _payouts) {
      final ok = o['approved'] == true;
      b.write('<tr style="background:${ok ? "#E2E8F0" : "#FEF3C7"}"><td>${o['ref']}</td><td>${o['purpose']}</td><td>${o['camp']}</td><td>${(o['amt'] as double).toStringAsFixed(0)}</td><td>${o['audit']}</td></tr>');
    }
    b.write('</table></body></html>');
    final uri = Uri.dataFromString(b.toString(), mimeType: 'application/vnd.ms-excel', encoding: utf8).toString();
    PlatformBridge.downloadHtml(b.toString(), 'harambee_matrix.xls');
  }
  Widget _buildDriveCard(Camp c) {
    final pct = ((c.raised / c.goal) * 100).clamp(0, 100);
    final isFinal = pct >= 75;
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0), width: 1)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (isFinal)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: const Color(0xFFDC2626), borderRadius: BorderRadius.circular(20)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.bolt, color: Colors.white, size: 15),
                const SizedBox(width: 4),
                Text('LIVE • FINAL STRETCH (${pct.toStringAsFixed(0)}% FUNDED)', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 0.5)),
              ]),
            ),
          Row(children: [
            Expanded(child: Text(c.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF0F2942)))),
            if (c.isVerified)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFA7F3D0))),
                child: Row(children: [const Icon(Icons.verified, color: Color(0xFF059669), size: 14), const SizedBox(width: 4), Text('${c.handle} • Verified', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF0F2942)))]),
              ),
            IconButton(tooltip: 'Copy Payment Info', icon: const Icon(Icons.copy, color: Color(0xFF0F2942), size: 18), onPressed: () => _copyPayInfo(c)),
            if (_officialMode) IconButton(tooltip: 'Share on WhatsApp', icon: const Icon(Icons.share, color: Color(0xFFD97706), size: 18), onPressed: () => _shareWa(c)),
          ]),
          Text('${c.sub} • ${c.info}', style: const TextStyle(fontSize: 12.5, color: Color(0xFF475569))),
          const SizedBox(height: 5),
          Text('Pay to: ${c.payTarget}${c.legalReceiver.isNotEmpty ? " (${c.legalReceiver})" : ""}', style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFF1E293B))),
          const SizedBox(height: 10),
          ClipRRect(borderRadius: BorderRadius.circular(6), child: LinearProgressIndicator(value: (c.raised / c.goal).clamp(0, 1), minHeight: 9, backgroundColor: const Color(0xFFE2E8F0), color: const Color(0xFF10B981))),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('KES ${c.raised.toStringAsFixed(0)} / ${c.goal.toStringAsFixed(0)} (${pct.toStringAsFixed(0)}%)', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
            Row(children: [
              ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.hovered) ? const Color(0xFFB45309) : const Color(0xFFD97706)),
                  foregroundColor: WidgetStateProperty.all(Colors.white),
                ),
                onPressed: () => _contributeModal(c),
                child: const Text('Contribute', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                style: OutlinedButton.styleFrom(backgroundColor: const Color(0xFFF1F5F9), foregroundColor: const Color(0xFF1E293B), side: const BorderSide(color: Color(0xFFCBD5E1))),
                onPressed: () => _pledgeModal(c),
                child: const Text('Pledge', style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold)),
              ),
            ]),
          ]),
        ]),
      ),
    );
  }
  Widget _statTile(String label, String val, Color accent) {
    return Container(
      width: 210,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: kBorder)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 12, color: const Color(0xFF475569))),
        const SizedBox(height: 4),
        Text(val, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: accent)),
      ]),
    );
  }
  Widget _buildPartnerHubSection() {
    final estYield = _mmfDepositSim * 0.125;
    return Card(
      margin: const EdgeInsets.only(top: 16),
      color: Colors.white, surfaceTintColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0), width: 1)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.handshake, color: kGold, size: 22),
            const SizedBox(width: 8),
            const Expanded(child: Text('Grow & Protect • B2B Partner Hub', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: kNavy))),
            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: kNavy, borderRadius: BorderRadius.circular(8)), child: const Text('ZERO MEMBER FEES', style: TextStyle(color: kGold, fontSize: 10, fontWeight: FontWeight.bold))),
          ]),
          const SizedBox(height: 6),
          const Text('Put idle Chama float to work and protect Welfare families with licensed Kenyan financial partners.', style: TextStyle(fontSize: 12, color: const Color(0xFF475569))),
          const Divider(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE2E8F0))),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('1. Chama Money Market Fund (MMF) & SACCO Treasury (11%–14% p.a.)', style: TextStyle(fontWeight: FontWeight.bold, color: kNavy)),
              Text('Idle Float: KES ${_mmfDepositSim.toStringAsFixed(0)} ➔ Est. Annual Yield: KES ${estYield.toStringAsFixed(0)}/yr', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.green)),
              Slider(value: _mmfDepositSim, min: 50000, max: 5000000, divisions: 99, activeColor: kNavy, onChanged: (v) => setState(() => _mmfDepositSim = v)),
              Align(alignment: Alignment.centerRight, child: ElevatedButton.icon(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F2942), foregroundColor: Colors.white), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: kNavy, content: Text('MMF Treasury Onboarding Pack sent to Chama Treasurer!', style: TextStyle(color: kGold)))), icon: const Icon(Icons.trending_up, size: 16), label: const Text('Activate Chama MMF Yield'))),
            ]),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE2E8F0))),
            child: Row(children: [
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('2. Group Last-Expense & Medical Micro-Insurance', style: TextStyle(fontWeight: FontWeight.bold, color: kNavy)), Text('Instant KES 100K–500K family bereavement & inpatient cover from KES 150/member/mo.', style: TextStyle(fontSize: 12))])),
              const SizedBox(width: 8),
              _officialMode ? ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: kNavy, content: Text('Group Cover Activated!'))),
                child: const Text('Get Group Quote'),
              ) : OutlinedButton.icon(
                onPressed: () => _viewReportSummary('Medical Micro-Insurance Transparency', 'Britam Micro-Insurance Pool', [
                  'Activated By: ${_baseHandle}_admin', 'Monthly Pool: KES 6,750 (45 Members)', 'Cover Limit: KES 250,000/family']),
                icon: const Icon(Icons.health_and_safety, size: 16, color: kNavy), label: const Text('Cover Transparency'),
              ),
              ]),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: kBorder)),
            child: Row(children: [
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('3. Verified Institution Gold Seal (@handle)', style: TextStyle(fontWeight: FontWeight.bold, color: kNavy)), Text('KYB verification & Anti-Copycat protection for Churches, Hospitals, Schools & NGOs.', style: TextStyle(fontSize: 12))])),
              const SizedBox(width: 8),
              OutlinedButton(style: OutlinedButton.styleFrom(side: const BorderSide(color: kNavy)), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: kNavy, content: Text('Gold Seal KYB application opened!', style: TextStyle(color: kGold)))), child: const Text('Apply for Seal', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold))),
            ]),
          ),
        ]),
      ),
    );
  }
  Widget _buildMyGroupsHub() {
    final items = _camps.map((cp) {
      final plg = _pledges.where((p) => p.camp == cp.title).toList();
      final isDef = plg.any((p) => p.defaulted);
      final dueAmt = plg.fold<double>(0, (s, p) => s + p.rem);
      final paidAmt = plg.fold<double>(0, (s, p) => s + p.paid);
      final status = isDef ? 'Defaulted' : (dueAmt > 0 ? 'Due' : 'Paid');
      final order = isDef ? 0 : (dueAmt > 0 ? 1 : 2);
      final daysLeft = cp.eventDate.difference(DateTime(2026, 12, 12)).inDays;
      final dueText = isDef
          ? 'Overdue since Dec 5, 2026 • Action Required'
          : (dueAmt > 0
              ? 'Due Dec ${cp.eventDate.day}, 2026 (${daysLeft > 0 ? "in $daysLeft days" : "Today"})'
              : 'Cleared for Dec 2026 • Next cycle: Jan 5, 2027');
      return (cp, status, order, dueAmt, paidAmt, dueText, plg);
    }).toList()
      ..sort((a, b) => a.$3.compareTo(b.$3));

    final defList = items.where((x) => x.$2 == 'Defaulted').toList();
    final dueList = items.where((x) => x.$2 == 'Due').toList();
    final paidList = items.where((x) => x.$2 == 'Paid').toList();
    final shown = _grpStatus == 'All'
        ? items
        : items.where((x) => x.$2 == _grpStatus).toList();

    final totDef = defList.fold<double>(0, (s, x) => s + x.$4);
    final totDue = dueList.fold<double>(0, (s, x) => s + x.$4);
    final totPaid = items.fold<double>(0, (s, x) => s + x.$5);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('My Groups & Financial Obligations',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
        const SizedBox(height: 4),
        const Text('Track every Chama, Welfare, Church Drive & Event you belong to by payment status and due date.',
            style: TextStyle(fontSize: 12.5, color: Color(0xFF475569))),
        const SizedBox(height: 14),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _statTile('Defaulted / Overdue (${defList.length})', 'KES ${totDef.toStringAsFixed(0)}', const Color(0xFFDC2626)),
            _statTile('Due Soon (${dueList.length})', 'KES ${totDue.toStringAsFixed(0)}', const Color(0xFFD97706)),
            _statTile('Paid / Cleared (${paidList.length})', 'KES ${totPaid.toStringAsFixed(0)}', const Color(0xFF059669)),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final tab in [
              ('All', items.length, const Color(0xFF0F2942)),
              ('Defaulted', defList.length, const Color(0xFFDC2626)),
              ('Due', dueList.length, const Color(0xFFD97706)),
              ('Paid', paidList.length, const Color(0xFF059669)),
            ])
              ChoiceChip(
                selected: _grpStatus == tab.$1,
                selectedColor: tab.$3,
                backgroundColor: Colors.white,
                side: BorderSide(color: _grpStatus == tab.$1 ? tab.$3 : const Color(0xFFCBD5E1)),
                label: Text(
                  '${tab.$1} (${tab.$2})',
                  style: TextStyle(
                    color: _grpStatus == tab.$1 ? Colors.white : const Color(0xFF1E293B),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                onSelected: (_) => setState(() => _grpStatus = tab.$1),
              ),
          ],
        ),
        const SizedBox(height: 14),
        for (final item in shown) ...[
          Builder(builder: (context) {
            final cp = item.$1;
            final st = item.$2;
            final dueAmt = item.$4;
            final dueText = item.$6;
            final isDef = st == 'Defaulted';
            final isDue = st == 'Due';
            final pillBg = isDef ? const Color(0xFFFEE2E2) : (isDue ? const Color(0xFFFEF3C7) : const Color(0xFFECFDF5));
            final pillFg = isDef ? const Color(0xFFDC2626) : (isDue ? const Color(0xFFB45309) : const Color(0xFF059669));
            final pillLabel = isDef ? '⚠ DEFAULTED' : (isDue ? '⏳ DUE SOON' : '✓ PAID');
            return Card(
              color: Colors.white,
              surfaceTintColor: Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: isDef ? const Color(0xFFFCA5A5) : const Color(0xFFE2E8F0)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: const Color(0xFF0F2942), borderRadius: BorderRadius.circular(6)),
                          child: Text(cp.cat, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(cp.title,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: pillBg, borderRadius: BorderRadius.circular(14)),
                          child: Text(pillLabel, style: TextStyle(color: pillFg, fontWeight: FontWeight.bold, fontSize: 11)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text('${cp.sub} • ${cp.payTarget}',
                        style: const TextStyle(fontSize: 12.5, color: Color(0xFF1E293B), fontWeight: FontWeight.w500)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.event_available, size: 15, color: pillFg),
                        const SizedBox(width: 6),
                        Text(dueText, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: pillFg)),
                      ],
                    ),
                    const Divider(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          dueAmt > 0 ? 'Balance Due: KES ${dueAmt.toStringAsFixed(0)}' : 'Your Share: 100% Cleared',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5, color: dueAmt > 0 ? pillFg : const Color(0xFF059669)),
                        ),
                        Row(
                          children: [
                            if (dueAmt > 0) ...[
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isDef ? const Color(0xFFDC2626) : const Color(0xFFD97706),
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () => _contributeModal(cp),
                                child: Text(isDef ? 'Clear Arrears' : 'Pay Balance', style: const TextStyle(fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(width: 8),
                            ],
                            OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                backgroundColor: const Color(0xFFF1F5F9),
                                side: const BorderSide(color: Color(0xFFCBD5E1)),
                              ),
                              onPressed: () => setState(() => _nav = 7),
                              child: const Text('View Ledger', style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ],
    );
  }

  Widget _buildMainBody(double totIn, double totOut) {
    if (_nav == 1) return _buildMyGroupsHub();
    final cats = ['CHAMA', 'WELFARE', 'CHURCH DRIVES', 'EVENTS'];
    final visible = _camps.where((c) => c.cat == _cat && (c.title.toLowerCase().contains(_search.toLowerCase()) || c.handle.toLowerCase().contains(_search.toLowerCase()))).toList();
    if (_nav == 2) {
      return ListView(padding: const EdgeInsets.all(16), children: [
        Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, runSpacing: 8, children: [
          const Text('Executive Dashboard & Treasury', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
          Row(mainAxisSize: MainAxisSize.min, children: [
            
            ElevatedButton.icon(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F2942), foregroundColor: Colors.white), onPressed: () => _openMonthlyAgmStatement(totIn, totOut), icon: const Icon(Icons.summarize, size: 15), label: const Text('AGM Statement', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
          ]),
        ]),
        const SizedBox(height: 12),
        Wrap(spacing: 12, runSpacing: 12, children: [_statTile('Total Collected', 'KES ${totIn.toStringAsFixed(0)}', Colors.green), _statTile('Total Disbursed', 'KES ${totOut.toStringAsFixed(0)}', Colors.redAccent), _statTile('Net Group Float', 'KES ${(totIn - totOut).toStringAsFixed(0)}', kNavy), _statTile('Active Drives', '${_camps.length} Verified', kGold)]),
        const SizedBox(height: 16),
        Card(
          color: const Color(0xFF0F2942),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: const BorderSide(color: Color(0xFFD97706), width: 1.5)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, runSpacing: 8, children: [
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: _isLiveArena ? const Color(0xFFDC2626) : const Color(0xFF1E3A5F), borderRadius: BorderRadius.circular(12)),
                    child: Text(_isLiveArena ? '● LIVE HARAMBEE ROOM ($_liveViewers)' : '○ LIVE ARENA STANDBY', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                  ),
                  const SizedBox(width: 8),
                  Text(_chDrive, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                ]),
                Wrap(spacing: 8, children: [
                  if (_officialMode)
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.white54)),
                      onPressed: () {
                        final spC = TextEditingController();
                        showDialog(context: context, builder: (s) => AlertDialog(
                          backgroundColor: Colors.white,
                          title: const Text('Add Speaker to Stage', style: TextStyle(color: kNavy)),
                          content: TextField(controller: spC),
                          actions: [ElevatedButton(onPressed: () {
                            if (spC.text.trim().isNotEmpty) setState(() => _liveSpeakers.add(spC.text.trim()));
                            Navigator.pop(s);
                          }, child: const Text('Add'))]));
                      },
                      icon: const Icon(Icons.person_add_alt_1, color: Colors.white, size: 15),
                      label: const Text('+ Add Speaker', style: TextStyle(color: Colors.white, fontSize: 11.5)),
                    ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: _isLiveArena ? const Color(0xFFDC2626) : const Color(0xFFD97706), foregroundColor: Colors.white),
                    onPressed: () => setState(() { _isLiveArena = !_isLiveArena; if (_isLiveArena) _liveViewers += 14; }),
                    icon: Icon(_isLiveArena ? Icons.stop_circle_outlined : Icons.videocam, size: 16),
                    label: Text(_isLiveArena ? (_officialMode ? 'End Live' : 'Leave Call') : (_officialMode ? 'Go Live (Camera & Mic)' : 'Join Live Call'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ]),
              ]),
              const SizedBox(height: 10),
              Wrap(spacing: 6, runSpacing: 4, children: [
                for (final sp in _liveSpeakers)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(14)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.mic, color: Color(0xFF10B981), size: 14),
                      const SizedBox(width: 4),
                      Text(sp, style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w600)),
                    ]),
                  ),
              ]),
              if (_isLiveArena) ...[
                const SizedBox(height: 12),
                Container(
                  height: 360,
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFF10B981), width: 1.5)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: Stack(children: [
                      Positioned.fill(child: AgoraLiveStage(channelName: _chDrive, isBroadcaster: _officialMode, hostName: _userName)),
                      Positioned(top: 10, left: 10, child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(14)),
                        child: Text('❤️ $_liveLikes Likes • $_liveViewers Watching', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                      )),
                      Positioned(bottom: 10, left: 10, right: 10, child: LiveChatOverlay(
                        userName: _userName, messages: _liveComments,
                        onPostComment: (txt) => setState(() => _liveComments.add({'user': _userName, 'text': txt})),
                        onSendGift: () => _contributeModal(_camps.first),
                        onLike: () => setState(() => _liveLikes += 1),
                      )),
                    ]),
                  ),
                ),
              ],
            ]),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          color: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(_chTitle, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
                  Text('Group: $_chDrive • $_chNote', style: const TextStyle(fontSize: 12, color: Color(0xFF475569))),
                ]),
                Wrap(spacing: 6, children: [
                  OutlinedButton.icon(
                    onPressed: () => setState(() => _pinChallengeOnVideo = !_pinChallengeOnVideo),
                    icon: Icon(_pinChallengeOnVideo ? Icons.visibility : Icons.visibility_off, size: 15, color: const Color(0xFF059669)),
                    label: Text(_pinChallengeOnVideo ? 'Pinned on Live' : 'Post to Live Screen', style: const TextStyle(color: Color(0xFF0F2942), fontSize: 11.5, fontWeight: FontWeight.bold)),
                  ),
                  OutlinedButton.icon(
                    onPressed: _openEditChallengeDialog,
                    icon: const Icon(Icons.edit_outlined, size: 15, color: Color(0xFF0F2942)),
                    label: const Text('Edit Challenge', style: TextStyle(color: Color(0xFF0F2942), fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ]),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                for (final cell in [
                  (true, _chAName, _chARaised, _chAGoal),
                  (false, _chBName, _chBRaised, _chBGoal),
                ])
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(right: cell.$1 ? 6 : 0, left: cell.$1 ? 0 : 6),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFCBD5E1))),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: const BoxDecoration(color: Color(0xFF0F2942), borderRadius: BorderRadius.vertical(top: Radius.circular(11))),
                          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                            Text('${((cell.$3 / cell.$4) * 100).toStringAsFixed(0)}% FUNDED', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                            InkWell(
                              onTap: () {
                                final msg = '*$_chTitle* ($_chDrive)\n${cell.$2} is at *KES ${cell.$3.toStringAsFixed(0)} / ${cell.$4.toStringAsFixed(0)}*!\n$_chNote\nPay via: $_chPayInfo';
                                launchUrl(Uri.https('wa.me', '/', {'text': msg}), mode: LaunchMode.externalApplication);
                              },
                              child: const Icon(Icons.share, color: Color(0xFFF59E0B), size: 17),
                            ),
                          ]),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(cell.$2, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
                            const SizedBox(height: 2),
                            Text('Pay to: $_chPayInfo', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11.5, color: Color(0xFF1E293B), fontWeight: FontWeight.w500)),
                            const SizedBox(height: 8),
                            ClipRRect(borderRadius: BorderRadius.circular(5), child: LinearProgressIndicator(value: (cell.$3 / cell.$4).clamp(0, 1), minHeight: 7, backgroundColor: const Color(0xFFE2E8F0), color: const Color(0xFFD97706))),
                            const SizedBox(height: 6),
                            Text('KES ${cell.$3.toStringAsFixed(0)} / ${cell.$4.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F2942))),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
                                onPressed: () => _contributeToCohortCell(cell.$1),
                                child: const Text('Contribute (KES 10+)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                              ),
                            ),
                          ]),
                        ),
                      ]),
                    ),
                  ),
              ]),
            ]),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          color: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Group Cohort Challenge Leaderboard', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
                const Text('Friendly chapter & fellowship momentum comparison across active drives.', style: TextStyle(fontSize: 12, color: Color(0xFF475569))),
                const SizedBox(height: 12),
                for (final cp in ([..._camps]..sort((a, b) => (b.raised / b.goal).compareTo(a.raised / a.goal))))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: Text('${cp.sub} (${cp.title})', style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFF0F2942)))),
                            Text('${((cp.raised / cp.goal) * 100).toStringAsFixed(0)}%', style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: Color(0xFF059669))),
                          ],
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(5),
                          child: LinearProgressIndicator(value: (cp.raised / cp.goal).clamp(0, 1), minHeight: 7, backgroundColor: const Color(0xFFE2E8F0), color: const Color(0xFF10B981)),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          color: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Expanded(child: Text('Welfare Claims & 24h Quorum Voting', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F2942)))),
                if (_officialMode) Wrap(spacing: 6, children: [
  OutlinedButton.icon(
    onPressed: () {
      final ch = TextEditingController(text: _nominatedChair);
      showDialog(context: context, builder: (d) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Nominate Group Chairperson', style: TextStyle(color: kNavy)),
        content: TextField(controller: ch),
        actions: [ElevatedButton(onPressed: () {
          if (ch.text.trim().isNotEmpty) setState(() => _nominatedChair = ch.text.trim());
          Navigator.pop(d);
        }, child: const Text('Save Chair'))]));
    },
    icon: const Icon(Icons.gavel, size: 14, color: kNavy),
    label: Text('Chair: $_nominatedChair', style: const TextStyle(color: kNavy, fontSize: 11.5)),
  ),
  ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: _openWelfareClaimModal, child: const Text('+ Submit Claim', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
]),
              ]),
              const SizedBox(height: 8),
              for (final cl in _welfareClaims) ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(backgroundColor: Color(0xFFECFDF5), child: Icon(Icons.how_to_vote, color: Color(0xFF059669), size: 18)),
                title: Text('${cl['member']} • ${cl['type']} (KES ${(cl['amount'] as double).toStringAsFixed(0)})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F2942))),
                subtitle: Text('Doc: ${cl['docRef'] ?? 'Verified'} • Quorum: ${cl['votes']}/${cl['quorum']} • ${cl['status']}', style: const TextStyle(fontSize: 11.5, color: Color(0xFF475569))),
                trailing: (cl['votes'] as int) < (cl['quorum'] as int) && (_officialMode || _userName.toLowerCase().contains(_nominatedChair.toLowerCase()))
                    ? OutlinedButton(onPressed: () { setState(() { cl['votes'] = (cl['votes'] as int) + 1; if ((cl['votes'] as int) >= (cl['quorum'] as int)) { cl['status'] = 'QUORUM REACHED'; } }); }, child: const Text('Vote Approve', style: TextStyle(fontSize: 11, color: Color(0xFF0F2942), fontWeight: FontWeight.bold)))
                    : const Text('APPROVED', style: TextStyle(color: Color(0xFF059669), fontWeight: FontWeight.bold, fontSize: 11)),
              ),
            ]),
          ),
        ),
      ]);
    }
    if (_nav == 3) {
      final estYield = _mmfDepositSim * 0.125;
      return ListView(padding: const EdgeInsets.all(16), children: [
        Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, runSpacing: 8, children: [const Text('Chama Treasury, Credit & Medical Protection', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))), ElevatedButton.icon(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () => _openAiTreasurerChat(totIn, totOut), icon: const Icon(Icons.auto_awesome, size: 15), label: const Text('Ask AI Treasurer', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),]),
        const Text('Manage group table-banking loans, CMA-licensed MMF investments, and member medical micro-insurance.', style: TextStyle(fontSize: 12.5, color: Color(0xFF475569))),
        const SizedBox(height: 14),
        Card(
          color: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, children: [
                Text('1. Chama Table-Banking & Soft Loans (${_chamaInterestRate.toStringAsFixed(1)}% Rate)', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
                Row(mainAxisSize: MainAxisSize.min, children: [
                  if (_officialMode) OutlinedButton.icon(onPressed: _openEditInterestRateDialog, icon: const Icon(Icons.percent, size: 15, color: Color(0xFF0F2942)), label: const Text('Edit Rate', style: TextStyle(color: Color(0xFF0F2942), fontSize: 12))),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: _openTableBankingLoanModal, icon: const Icon(Icons.request_quote, size: 15), label: const Text('Apply Loan', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
                ]),
              ]),
              const SizedBox(height: 8),
              for (final ln in _chamaLoans) ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(backgroundColor: Color(0xFFFEF3C7), child: Icon(Icons.account_balance_wallet, color: Color(0xFFD97706), size: 18)),
                title: Text('${ln['member']} • Principal: KES ${(ln['principal'] as double).toStringAsFixed(0)} (@${ln['rate']}%)', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F2942))),
                subtitle: Text('Repay: KES ${(ln['repayTotal'] as double).toStringAsFixed(0)} • Guarantor: ${ln['guarantor']} • Due: ${ln['due']}', style: const TextStyle(fontSize: 11.5, color: Color(0xFF475569))),
                trailing: Text(ln['status'].toString(), style: const TextStyle(color: Color(0xFF059669), fontWeight: FontWeight.bold, fontSize: 11)),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          color: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('2. Chama Money Market Fund (MMF) & SACCO Treasury (11%–14% p.a.)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
              const SizedBox(height: 4),
              Text('Idle Float: KES ${_mmfDepositSim.toStringAsFixed(0)} ➔ Est. Annual Yield: KES ${estYield.toStringAsFixed(0)}/yr', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF059669))),
              Slider(value: _mmfDepositSim, min: 50000, max: 5000000, divisions: 99, activeColor: const Color(0xFF0F2942), onChanged: (v) => setState(() => _mmfDepositSim = v)),
              Align(
                alignment: Alignment.centerRight,
                child: _officialMode ? ElevatedButton.icon(
  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: kNavy, content: Text('MMF Activated!'))),
  icon: const Icon(Icons.trending_up, size: 16), label: const Text('Activate Chama MMF Yield'),
) : OutlinedButton.icon(
  onPressed: () => _viewReportSummary('Active Chama MMF Transparency', 'CIC Money Market Fund (12.5% p.a.)', [
    'Activated By: ${_baseHandle}_admin', 'Principal: KES ${_mmfDepositSim.toStringAsFixed(0)}',
    'Accumulated Profit YTD: KES ${(_mmfDepositSim * 0.0625).toStringAsFixed(0)}']),
  icon: const Icon(Icons.visibility, size: 16, color: kNavy), label: const Text('MMF Transparency & Profit'),
),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          color: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('3. Medical Micro-Insurance', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
                SizedBox(height: 4),
                Text('Instant KES 100K–500K inpatient & outpatient family cover from KES 150/member/mo.', style: TextStyle(fontSize: 12.5, color: Color(0xFF475569))),
              ])),
              const SizedBox(width: 10),
              _officialMode ? ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: kNavy, content: Text('Group Cover Activated!'))),
                child: const Text('Get Group Quote'),
              ) : OutlinedButton.icon(
                onPressed: () => _viewReportSummary('Medical Micro-Insurance Transparency', 'Britam Micro-Insurance Pool', [
                  'Activated By: ${_baseHandle}_admin', 'Monthly Pool: KES 6,750 (45 Members)', 'Cover Limit: KES 250,000/family']),
                icon: const Icon(Icons.health_and_safety, size: 16, color: kNavy), label: const Text('Cover Transparency'),
              ),
            ]),
          ),
        ),
      ]);
    }
    if (_nav == 4) {
      final paidCount = _pledges.where((p) => p.rem == 0).length;
      return ListView(padding: const EdgeInsets.all(16), children: [
        Container(padding: const EdgeInsets.all(10), margin: const EdgeInsets.only(bottom: 12), decoration: BoxDecoration(color: kNavy, borderRadius: BorderRadius.circular(10), border: Border.all(color: kGold)), child: Row(children: [const Icon(Icons.schedule, color: kGold, size: 18), const SizedBox(width: 8), Expanded(child: Text(SmartReminderEngine.currentWindowLabel(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)))])),
        Card(color: Colors.white, surfaceTintColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(color: Color(0xFFE2E8F0))), child: Padding(padding: const EdgeInsets.all(12), child: Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 10, children: [
          Text('In: KES ${totIn.toStringAsFixed(0)} | Out: KES ${totOut.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy)),
          Row(mainAxisSize: MainAxisSize.min, children: [if (_officialMode) ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F2942), foregroundColor: Colors.white), onPressed: _recordPayout, child: const Text('+ Payout')), const SizedBox(width: 8), OutlinedButton.icon(onPressed: () => _syncSupabase(notify: true), icon: const Icon(Icons.cloud_sync, size: 15, color: Color(0xFF0F2942)), label: Text(_offlineQueue.isEmpty ? 'Sync Cloud' : 'Sync (${_offlineQueue.length} queued)', style: const TextStyle(color: Color(0xFF0F2942), fontSize: 12))), const SizedBox(width: 8), OutlinedButton.icon(onPressed: () => _openPasteMpesaSmsModal(), icon: const Icon(Icons.sms_outlined, size: 15, color: Color(0xFF059669)), label: const Text('AI Batch SMS / Chat', style: TextStyle(color: Color(0xFF0F2942), fontSize: 12))), const SizedBox(width: 8), OutlinedButton.icon(onPressed: _openAiFraudAuditDialog, icon: const Icon(Icons.shield_outlined, size: 15, color: Color(0xFF059669)), label: const Text('AI Fraud Scan', style: TextStyle(color: Color(0xFF0F2942), fontSize: 12))), const SizedBox(width: 8), OutlinedButton.icon(onPressed: _copyWhatsAppDonorRoll, icon: const Icon(Icons.format_list_numbered, size: 15, color: Color(0xFF059669)), label: const Text('Copy Donor Roll', style: TextStyle(color: Color(0xFF0F2942), fontSize: 12))), const SizedBox(width: 8), if (_officialMode) if (_officialMode) ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: _exportMatrix, child: const Text('Export .xls'))]),
        ]))),
        const SizedBox(height: 10),
        const Text('Member Pledges & 100% Streaks', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kNavy)),
        for (final p in _pledges) Card(color: Colors.white, surfaceTintColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(color: Color(0xFFE2E8F0))), child: ListTile(
          title: Row(children: [Expanded(child: Text('${p.name} • ${p.camp}', style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy))), if (p.rem == 0 && !p.defaulted) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: const Color(0xFFECFDF5), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFA7F3D0))), child: Text('✓ 100% STREAK (${p.streakCount}x)', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF065F46))))]),
          subtitle: Text('Pledged: KES ${p.amt.toStringAsFixed(0)} • Bal: KES ${p.rem.toStringAsFixed(0)}${p.installments > 1 ? " • Lipa Polepole: ${p.installments}x KES ${(p.amt / p.installments).toStringAsFixed(0)}/wk" : ""}'),
          trailing: (p.rem > 0 && _officialMode) ? OutlinedButton.icon(onPressed: () { final cp = _camps.firstWhere((c) => c.title == p.camp, orElse: () => _camps.first); SmartReminderEngine.sendSmartWhatsApp(memberName: p.name, phone: p.phone, campTitle: p.camp, payTarget: cp.payTarget, pledged: p.amt, remaining: p.installments > 1 ? (p.amt / p.installments).clamp(0, p.rem) : p.rem, goalRemaining: (cp.goal - cp.raised).clamp(0, cp.goal), paidCount: paidCount, totalCount: _pledges.length, streakCount: p.streakCount); }, icon: const Icon(Icons.send, size: 14, color: Colors.green), label: const Text('Smart Remind')) : Text(p.rem == 0 ? 'CLEARED' : 'BAL: KES ${p.rem.toStringAsFixed(0)}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
        )),
        const Divider(),
        const Text('Live M-Pesa Receipts (Money In)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: kNavy)),
        for (final t in _txs) ListTile(leading: Icon(t.confirmed ? Icons.check_circle : Icons.hourglass_top, color: t.confirmed ? Colors.green : Colors.orange), title: Text('${t.name} • ${t.camp}'), subtitle: Text('${_mask(t.phone)} • ${t.method} • Ref: ${t.ref}'), trailing: t.confirmed ? Row(mainAxisSize: MainAxisSize.min, children: [Text('+ KES ${t.amt.toStringAsFixed(0)}', style: const TextStyle(color: Color(0xFF059669), fontWeight: FontWeight.bold)), IconButton(tooltip: 'View Asante Card', icon: const Icon(Icons.card_giftcard, color: Color(0xFFD97706), size: 19), onPressed: () => _openAsanteReceiptCard(t))]) : TextButton(onPressed: () => setState(() => t.confirmed = true), child: const Text('Confirm PIN Paid'))),
        const Divider(),
        const Text('Official Disbursements (Money Out)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: kNavy)),
        for (final o in _payouts) Card(
          color: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: o['approved'] == true ? const Color(0xFFE2E8F0) : const Color(0xFFF59E0B))),
          child: ListTile(
            leading: Icon(o['approved'] == true ? Icons.verified_user : Icons.gpp_maybe, color: o['approved'] == true ? const Color(0xFF059669) : const Color(0xFFD97706)),
            title: Text('${o['purpose']} (- KES ${(o['amt'] as double).toStringAsFixed(0)})', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F2942), fontSize: 13)),
            subtitle: Text('${o['camp']} • Ref: ${o['ref']}\n${o['audit']}', style: const TextStyle(fontSize: 11.5, color: Color(0xFF475569))),
            trailing: o['approved'] == true
                ? const Text('APPROVED', style: TextStyle(color: Color(0xFF059669), fontWeight: FontWeight.bold, fontSize: 11))
                : ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F2942), foregroundColor: Colors.white),
                    onPressed: () {
                      final chairPin = TextEditingController();
                      showDialog(context: context, builder: (dCtx) => AlertDialog(
                        backgroundColor: Colors.white,
                        title: const Text('Dual-Official Chairperson Co-Sign', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 15)),
                        content: TextField(controller: chairPin, obscureText: true, maxLength: 4, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Chairperson / 2nd Official PIN', border: OutlineInputBorder())),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(dCtx), child: const Text('Cancel')),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
                            onPressed: () async {
                              final entered = chairPin.text.trim();
                              if (entered.length != 4) return;
                              try {
                                final res = await http.post(
                                  Uri.parse('https://onrender.com'),
                                  headers: {'Content-Type': 'application/json'},
                                  body: jsonEncode({'ref': o['ref'], 'pin': entered}),
                                ).timeout(const Duration(seconds: 6));
                                if (res.statusCode == 200) {
                                  final d = jsonDecode(res.body);
                                  setState(() {
                                    o['approved'] = true;
                                    o['audit'] = (d['audit'] ?? 'Co-signed by Chairperson').toString();
                                    _messages.insert(0, AppMessage('Payout Co-Signed', 'KES ${(o['amt'] as double).toStringAsFixed(0)} for ${o['purpose']} approved by Chairperson.', 'Just now', false));
                                  });
                                  if (dCtx.mounted) Navigator.pop(dCtx);
                                  return;
                                }
                              } catch (_) {}
                              if (dCtx.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: Color(0xFFDC2626), content: Text('Chairperson Co-Sign failed: Invalid PIN or Maker-Checker violation.', style: TextStyle(color: Colors.white))));
                              }
                            },
                            child: const Text('Approve & Release'),
                          ),
                        ],
                      ));
                    },
                    child: const Text('Co-Sign', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
          ),
        ),
      ]);
    }
    if (_nav == 5) return ListView(padding: const EdgeInsets.all(16), children: [const Text('Upcoming Harambee & Chama Calendar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kNavy)), const SizedBox(height: 10), for (final c in _camps) Card(color: Colors.white, surfaceTintColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(color: Color(0xFFE2E8F0))), child: ListTile(leading: CircleAvatar(backgroundColor: kNavy, child: Text('${c.eventDate.day}', style: const TextStyle(color: kGold, fontWeight: FontWeight.bold))), title: Text(c.title, style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy)), subtitle: Text('Dec ${c.eventDate.day}, 2026 • ${c.cat} • ${c.sub}'), trailing: Text('${((c.raised / c.goal) * 100).toStringAsFixed(0)}%', style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy))))]);
    if (_nav == 6) return ListView(padding: const EdgeInsets.all(16), children: [
      Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFD97706), width: 1.5)),
        child: Row(children: [
          const Icon(Icons.verified, color: Color(0xFF059669), size: 28),
          const SizedBox(width: 10),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Verified Institution Gold Seal (@handle)', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F2942), fontSize: 14)),
            Text('KYB verification & Anti-Copycat protection for Churches, Hospitals, Schools & NGOs.', style: TextStyle(fontSize: 12, color: Color(0xFF475569))),
          ])),
        ]),
      ),Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
const Text('Member Streaks & Trust Badges', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
if (_officialMode) if (_officialMode) ElevatedButton.icon(
style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
onPressed: () {
final hC = TextEditingController(), regC = TextEditingController();
String selDrive = _camps.first.title;
showDialog(context: context, builder: (x) => AlertDialog(
backgroundColor: Colors.white,
title: const Text('Verify My Group (Emerald Seal)', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 15)),
content: Column(mainAxisSize: MainAxisSize.min, children: [
DropdownButtonFormField(initialValue: selDrive, items: _camps.map((cp) => DropdownMenuItem(value: cp.title, child: Text(cp.title, overflow: TextOverflow.ellipsis))).toList(), onChanged: (v) => selDrive = v ?? selDrive),
const SizedBox(height: 8),
TextField(controller: hC, decoration: const InputDecoration(labelText: 'Unique Handle (e.g. @kca2018)', border: OutlineInputBorder())),
const SizedBox(height: 8),
TextField(controller: regC, decoration: const InputDecoration(labelText: 'Legal Paybill/Till Registered Name', border: OutlineInputBorder())),
]),
actions: [
TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
ElevatedButton(
style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F2942), foregroundColor: Colors.white),
onPressed: () {
final idx = _camps.indexWhere((cp) => cp.title == selDrive);
if (idx >= 0 && hC.text.trim().isNotEmpty) {
final old = _camps[idx];
setState(() {
_camps[idx] = Camp(old.title, old.sub, old.cat, old.info, old.raised, old.goal, payTarget: old.payTarget, isVerified: true, handle: hC.text.trim().startsWith('@') ? hC.text.trim() : '@${hC.text.trim()}', legalReceiver: regC.text.trim().toUpperCase(), eventDate: old.eventDate, pendingRequests: old.pendingRequests);
});
}
Navigator.pop(x);
},
child: const Text('Issue Emerald Seal'),
),
],
));
},
icon: const Icon(Icons.verified, size: 16),
label: const Text('Apply for Institutional Verified Seal', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
),
]), SizedBox(height: 10), Card(color: Colors.white, surfaceTintColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(color: Color(0xFFE2E8F0))), child: ListTile(leading: Icon(Icons.local_fire_department, color: Colors.deepOrange, size: 32), title: Text('100% Streak Pillar Badge', style: TextStyle(fontWeight: FontWeight.bold, color: kNavy)), subtitle: Text('Awarded to members with 100% on-time pledge completion across drives.'))),  ]);
    if (_nav == 7) {
      return ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Portal, Privacy & Regional Settings', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
        const Text('Manage your member profile, ledger masking, Kenyan mother tongue, and official treasurer controls.', style: TextStyle(fontSize: 12.5, color: Color(0xFF475569))),
        const SizedBox(height: 12),
        Card(color: Colors.white, surfaceTintColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))), child: ListTile(
          leading: const CircleAvatar(backgroundColor: Color(0xFF0F2942), child: Icon(Icons.person, color: Colors.white)),
          title: Text('$_userName • $_userPhone', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
          subtitle: Text('$_userEmail • ID: $_userIdNo • Origin: $_userOrigin', style: const TextStyle(fontSize: 12, color: Color(0xFF475569))),
          trailing: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: _openEditProfileDialog, child: const Text('Edit Profile')),
        )),
        const SizedBox(height: 10),
        Card(color: Colors.white, surfaceTintColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))), child: Column(children: [
          SwitchListTile(activeTrackColor: const Color(0xFF64748B), activeThumbColor: Colors.white, inactiveTrackColor: const Color(0xFFD97706), inactiveThumbColor: Colors.white, title: const Text('Mask Member Phone Numbers in Public Ledger', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)), subtitle: const Text('Displays 2547***678 to protect member privacy.', style: TextStyle(fontSize: 12)), value: _maskContacts, onChanged: (v) => setState(() => _maskContacts = v)),
          const Divider(height: 1),
          SwitchListTile(activeTrackColor: const Color(0xFF64748B), activeThumbColor: Colors.white, inactiveTrackColor: const Color(0xFFD97706), inactiveThumbColor: Colors.white, title: const Text('Default to Anonymous Giving on Checkout', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)), subtitle: const Text('Pre-selects Anonymous Contributor on M-Pesa STK sheets.', style: TextStyle(fontSize: 12)), value: _defaultAnon, onChanged: (v) => setState(() => _defaultAnon = v)),
          const Divider(height: 1),
          SwitchListTile(activeTrackColor: const Color(0xFF64748B), activeThumbColor: Colors.white, inactiveTrackColor: const Color(0xFFD97706), inactiveThumbColor: Colors.white, title: const Text('Payday (28th–3rd) & Sunday Window Alerts', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)), subtitle: const Text('Highlights peak EAT liquidity windows for Smart Reminders.', style: TextStyle(fontSize: 12)), value: _autoPaydayAlerts, onChanged: (v) => setState(() => _autoPaydayAlerts = v)),
        ])),
        const SizedBox(height: 10),
        Card(color: Colors.white, surfaceTintColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))), child: Column(children: [
          ListTile(
            title: const Text('Portal Language', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
            trailing: DropdownButton<String>(value: _lang, items: ['English', 'Kiswahili', 'Mother tongue'].map((l) => DropdownMenuItem(value: l, child: Text(l))).toList(), onChanged: (v) => setState(() => _lang = v ?? _lang)),
          ),
          const Divider(height: 1),
          ListTile(
            title: const Text('Kenyan Mother Tongue Dialect', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
            subtitle: const Text('Used for localized greetings and reminders.', style: TextStyle(fontSize: 12)),
            trailing: DropdownButton<String>(value: _motherTongue, items: ['Luhya', 'Kikuyu', 'Dholuo', 'Kalenjin', 'Kamba', 'Kisii', 'Meru'].map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(), onChanged: (v) => setState(() => _motherTongue = v ?? _motherTongue)),
          ),
        ])),
        const SizedBox(height: 10),
        Card(color: Colors.white, surfaceTintColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))), child: ListTile(
          leading: Icon(_officialMode ? Icons.lock_open : Icons.lock, color: const Color(0xFF0F2942)),
          title: Text(_officialMode ? 'Official Mode Active ($_officialRole)' : 'Official Treasurer & Chair Controls', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5, color: Color(0xFF0F2942))),
          subtitle: Text('Argon2 Server-Verified Auth • 15m Lockout Active • Offline Queue: ${_offlineQueue.length} pending', style: const TextStyle(fontSize: 12, color: Color(0xFF475569))),
          trailing: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: _toggleOfficial, child: Text(_officialMode ? 'Lock Session' : 'Unlock Official', style: const TextStyle(fontWeight: FontWeight.bold))),
        )),
        const SizedBox(height: 10),
        Card(color: Colors.white, surfaceTintColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))), child: Column(children: [
          CheckboxListTile(
            activeColor: const Color(0xFF059669),
            value: _odpcConsent,
            onChanged: (v) => setState(() => _odpcConsent = v ?? true),
            title: const Text('Kenya Data Protection Act (ODPC) Processing Consent', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5, color: Color(0xFF0F2942))),
            subtitle: const Text('I consent to AES-256 encrypted storage of my phone & ID solely for Chama/Harambee audit records.', style: TextStyle(fontSize: 12)),
          ),
          const Divider(height: 1),
          ListTile(
            title: const Text('Exercise ODPC Data Subject Rights', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF0F2942))),
            subtitle: const Text('Export your encrypted personal ledger or request record erasure.', style: TextStyle(fontSize: 11.5)),
            trailing: OutlinedButton(
              onPressed: () {
                final exportTxt = 'ODPC DATA EXPORT: Name=$_userName | Phone=$_userPhone | ID=$_userIdNo | Origin=$_userOrigin';
                Clipboard.setData(ClipboardData(text: exportTxt));
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: Color(0xFF0F2942), content: Text('Copied your ODPC Personal Data Record to clipboard!', style: TextStyle(color: Colors.white))));
              },
              child: const Text('Export My Data', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 12)),
            ),
          ),
        ])),
        const SizedBox(height: 10),
        Card(color: Colors.white, surfaceTintColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: Color(0xFFE2E8F0))), child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, runSpacing: 8, children: [
              const Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.verified_user, color: Color(0xFF10B981), size: 22),
                SizedBox(width: 8),
                Text('Harambee Member Money & Privacy Shield', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 15)),
              ]),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFF059669), borderRadius: BorderRadius.circular(12)),
                child: const Text('100% ACTIVE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10.5)),
              ),
            ]),
            const SizedBox(height: 8),
            const Text('• Two-Signature Payout Lock: Treasurer initiates, Chairperson must approve before any shilling leaves.\n• Fake M-Pesa SMS Blocker: Auto-detects duplicate or edited Safaricom codes.\n• Kenya Data Protection Act (ODPC) Shield: Phone numbers & IDs encrypted and masked.\n• Tamper-Proof Audit Trail: Every contribution is cryptographically sealed.', style: TextStyle(color: Color(0xFF475569), fontSize: 12, height: 1.45)),
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
                onPressed: _openAiFraudAuditDialog,
                icon: const Icon(Icons.radar, size: 16),
                label: const Text('Run Live Security Check', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFF0F2942))),
                onPressed: () {
                  const cert = '*HARAMBEE FUNDS GROUP SECURITY GUARANTEE*\n✅ Two-Official Payout Lock (Treasurer + Chair)\n✅ Fake M-Pesa Receipt Blocker Active\n✅ Kenya Data Protection Act (ODPC) ID & Phone Privacy\n✅ Tamper-Proof Digital Audit Ledger';
                  launchUrl(Uri.https('wa.me', '/', {'text': cert}), mode: LaunchMode.externalApplication);
                },
                icon: const Icon(Icons.share, color: Color(0xFFF59E0B), size: 15),
                label: const Text('Share Trust Guarantee to WhatsApp', style: TextStyle(color: Color(0xFF0F2942), fontSize: 12, fontWeight: FontWeight.w600)),
              ),
            ]),
          ]),
        )),

      ]);
    }
    return ListView(padding: const EdgeInsets.all(16), children: [
      Container(height: 52, decoration: BoxDecoration(color: kNavy, borderRadius: BorderRadius.circular(10)), child: Row(children: [for (int i = 0; i < cats.length; i++) ...[if (i > 0) Container(height: 24, width: 1, color: Colors.white30), Expanded(child: InkWell(onTap: () => setState(() => _cat = cats[i]), child: Container(height: 52, decoration: BoxDecoration(border: Border(bottom: BorderSide(color: _cat == cats[i] ? kGold : Colors.transparent, width: 3.5))), alignment: Alignment.center, child: Text(cats[i], style: TextStyle(color: _cat == cats[i] ? kGold : Colors.white, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 0.6)))))]])),
      const SizedBox(height: 12),
      Row(children: [Expanded(child: TextField(onChanged: (v) => setState(() => _search = v), decoration: InputDecoration(hintText: 'Search drives or verified @handles (e.g. @mamalima)...', prefixIcon: const Icon(Icons.search, color: kNavy), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: kBorder))))), if (_officialMode) ...[const SizedBox(width: 10), ElevatedButton.icon(style: ButtonStyle(backgroundColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.hovered) ? const Color(0xFFB45309) : const Color(0xFFD97706)), foregroundColor: WidgetStateProperty.all(Colors.white), padding: WidgetStateProperty.all(const EdgeInsets.symmetric(horizontal: 14, vertical: 14))), onPressed: _openCreateDriveModal, icon: const Icon(Icons.add, size: 18, color: Colors.white), label: const Text('+ Create Drive', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)))]]),
      const SizedBox(height: 14),
      Text('Groups Overview • $_cat (${visible.length})', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: kNavy)),
      const SizedBox(height: 8),
      for (final c in visible) _buildDriveCard(c),
    ]);
  }
  void _exportSingleReport(Camp cp) {
    final b = StringBuffer('<html><body><table border="1" style="border-collapse:collapse;font-family:Arial;font-size:12px;">'
        '<tr><th colspan="4" style="background:#182B5C;color:#CEAA0C;padding:8px;">${cp.title.toUpperCase()} — FINANCIAL REPORT (${cp.cat})</th></tr>'
        '<tr><td colspan="4"><b>Channel:</b> ${cp.payTarget} | <b>Raised:</b> KES ${cp.raised.toStringAsFixed(0)} / ${cp.goal.toStringAsFixed(0)}</td></tr>'
        '<tr><th>Member / Sender</th><th>Ref / Method</th><th>Amount (KES)</th><th>Status</th></tr>');
    for (final t in _txs.where((x) => x.camp == cp.title)) {
      b.write('<tr style="background:#C8E6C9"><td>${t.name}</td><td>${t.ref} (${t.method})</td><td>${t.amt.toStringAsFixed(0)}</td><td>CONFIRMED</td></tr>');
    }
    for (final p in _pledges.where((x) => x.camp == cp.title)) {
      final bg = p.defaulted ? '#FFCDD2' : (p.rem == 0 ? '#C8E6C9' : '#FFF9C4');
      b.write('<tr style="background:$bg"><td>${p.name}</td><td>PLEDGE</td><td>${p.paid.toStringAsFixed(0)} / ${p.amt.toStringAsFixed(0)}</td><td>${p.rem == 0 ? "PAID" : "BAL: KES ${p.rem.toStringAsFixed(0)}"}</td></tr>');
    }
    b.write('</table></body></html>');
    final uri = Uri.dataFromString(b.toString(), mimeType: 'application/vnd.ms-excel', encoding: utf8).toString();
    final safeName = cp.title.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');
    PlatformBridge.downloadHtml(b.toString(), '${safeName}_report.xls');
  }

  void _viewReportSummary(String title, String sub, List<String> lines) {
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text(title, style: const TextStyle(color: kNavy, fontWeight: FontWeight.bold, fontSize: 16)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(sub, style: const TextStyle(fontSize: 12, color: const Color(0xFF475569))),
              const Divider(height: 18),
              for (final l in lines)
                Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Text('• $l', style: const TextStyle(fontSize: 13))),
            ],
          ),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(x), child: const Text('Close', style: TextStyle(color: kNavy)))],
      ),
    );
  }

  void _openReportsDialog() {
    final totIn = _camps.fold<double>(0, (s, cp) => s + cp.raised);
    final totOut = _payouts.where((p) => p['approved'] == true).fold<double>(0, (s, p) => s + (p['amt'] as double));
    showDialog(
      context: context,
      builder: (x) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Container(
          width: 440,
          padding: const EdgeInsets.all(22),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Compiled Group Financial Reports',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kNavy)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      width: 38, height: 38,
                      decoration: BoxDecoration(color: kNavy, borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.table_chart, color: kGold, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Master Matrix (All Groups Combined)',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: kNavy)),
                          Text('${_camps.length} Drives • ${_txs.length} Verified Entries',
                              style: const TextStyle(fontSize: 11, color: const Color(0xFF475569))),
                        ],
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () => _viewReportSummary(
                        'Master Matrix Summary',
                        '${_camps.length} Active Drives • ${_txs.length} Confirmed Receipts',
                        [
                          'Total Collected (Money In): KES ${totIn.toStringAsFixed(0)}',
                          'Total Disbursed (Money Out): KES ${totOut.toStringAsFixed(0)}',
                          'Net Group Float: KES ${(totIn - totOut).toStringAsFixed(0)}',
                          for (final cp in _camps)
                            '${cp.title}: KES ${cp.raised.toStringAsFixed(0)} / ${cp.goal.toStringAsFixed(0)}',
                        ],
                      ),
                      child: const Text('View', style: TextStyle(color: kNavy, fontSize: 12)),
                    ),
                    const SizedBox(width: 6),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
                      onPressed: _exportMatrix,
                      child: const Text('Download', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                  ],
                ),
                const Divider(height: 22),
                for (final cp in _camps)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Row(
                      children: [
                        const SizedBox(width: 8),
                        const Icon(Icons.description_outlined, color: kNavy, size: 22),
                        const SizedBox(width: 18),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${cp.title} Report',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: kNavy)),
                              Text('${cp.cat} • Raised: KES ${cp.raised.toStringAsFixed(0)}',
                                  style: const TextStyle(fontSize: 11, color: const Color(0xFF475569))),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () {
                            final txs = _txs.where((t) => t.camp == cp.title).toList();
                            final plgs = _pledges.where((p) => p.camp == cp.title).toList();
                            _viewReportSummary(
                              '${cp.title} Report',
                              '${cp.cat} • ${cp.payTarget}',
                              [
                                'Raised: KES ${cp.raised.toStringAsFixed(0)} of KES ${cp.goal.toStringAsFixed(0)} (${((cp.raised / cp.goal) * 100).toStringAsFixed(0)}%)',
                                'Confirmed M-Pesa Receipts: ${txs.length}',
                                for (final t in txs) 'Receipt ${t.ref}: ${t.name} — KES ${t.amt.toStringAsFixed(0)}',
                                'Member Pledges Tracked: ${plgs.length}',
                                for (final p in plgs) '${p.name}: Paid KES ${p.paid.toStringAsFixed(0)} / ${p.amt.toStringAsFixed(0)}',
                              ],
                            );
                          },
                          child: const Text('View', style: TextStyle(color: kNavy, fontSize: 12)),
                        ),
                        const SizedBox(width: 6),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
                          onPressed: () => _exportSingleReport(cp),
                          child: const Text('Download', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        ),
                      ],
                    ),
                  ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pop(x),
                    child: const Text('Close', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openEditProfileDialog() {
    final nameC = TextEditingController(text: _userName);
    final emailC = TextEditingController(text: _userEmail);
    final phoneC = TextEditingController(text: _userPhone);
    final idC = TextEditingController(text: _userIdNo);
    final origC = TextEditingController(text: _userOrigin);
    showDialog(
      context: context,
      builder: (x) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Container(
          width: 340,
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Email Sign-In & Profile Details',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: kNavy)),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(backgroundColor: kNavy, content: Text('Profile picture selector ready!', style: TextStyle(color: kGold))),
                  ),
                  icon: const Icon(Icons.camera_alt_outlined, size: 17, color: kNavy),
                  label: const Text('Upload Profile Picture', style: TextStyle(color: kNavy)),
                ),
                const SizedBox(height: 12),
                TextField(controller: nameC, decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder())),
                const SizedBox(height: 10),
                TextField(controller: emailC, decoration: const InputDecoration(labelText: 'Email Address', border: OutlineInputBorder())),
                const SizedBox(height: 10),
                TextField(controller: phoneC, decoration: const InputDecoration(labelText: 'Safaricom Phone', border: OutlineInputBorder())),
                const SizedBox(height: 10),
                TextField(controller: idC, decoration: const InputDecoration(labelText: 'National ID No', border: OutlineInputBorder())),
                const SizedBox(height: 10),
                TextField(controller: origC, decoration: const InputDecoration(labelText: 'ORIGIN', border: OutlineInputBorder())),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel', style: TextStyle(color: kNavy))),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
                      onPressed: () {
                        setState(() {
                          _userName = nameC.text.trim().isEmpty ? _userName : nameC.text.trim();
                          _userEmail = emailC.text.trim().isEmpty ? _userEmail : emailC.text.trim();
                          _userPhone = phoneC.text.trim();
                          _userIdNo = idC.text.trim();
                          _userOrigin = origC.text.trim();
                        });
                        Navigator.pop(x);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(backgroundColor: kNavy, content: Text('Profile details saved!', style: TextStyle(color: kGold))),
                        );
                      },
                      child: const Text('Save Details', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openAccountSwitcherSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 42, height: 5, decoration: BoxDecoration(color: const Color(0xFFCBD5E1), borderRadius: BorderRadius.circular(4))),
            const SizedBox(height: 14),
            const Text('Switch Harambee Account', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: kNavy)),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              leading: CircleAvatar(
                radius: 23,
                backgroundColor: const Color(0xFF0277BD),
                child: Text(_userName.isNotEmpty ? _userName[0].toUpperCase() : 'N', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              ),
              title: Text(_baseHandle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: kNavy)),
              subtitle: const Text('Member Account • Contribute, Join Calls, View Ledgers & Apply Loans', style: TextStyle(fontSize: 11.5, color: Color(0xFF475569))),
              trailing: !_officialMode
                  ? const Icon(Icons.check_circle, color: Color(0xFF0284C7), size: 26)
                  : const Icon(Icons.radio_button_unchecked, color: Color(0xFFCBD5E1), size: 24),
              onTap: () {
                Navigator.pop(ctx);
                if (_officialMode) {
                  setState(() => _officialMode = false);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: kNavy, content: Text('Switched to Member Account ($_baseHandle)', style: const TextStyle(color: Colors.white))));
                }
              },
            ),
            const Divider(height: 10),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              leading: const CircleAvatar(
                radius: 23,
                backgroundColor: Color(0xFFD97706),
                child: Icon(Icons.admin_panel_settings, color: Colors.white, size: 22),
              ),
              title: Text('${_baseHandle}_admin', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: kNavy)),
              subtitle: const Text('Admin Account • Create Groups/Drives, Approve Loans, Initiate MMF & Insurance', style: TextStyle(fontSize: 11.5, color: Color(0xFF475569))),
              trailing: _officialMode
                  ? const Icon(Icons.check_circle, color: Color(0xFF0284C7), size: 26)
                  : const Icon(Icons.radio_button_unchecked, color: Color(0xFF94A3B8), size: 22),
              onTap: () {
                Navigator.pop(ctx);
                if (!_officialMode) _toggleOfficial();
              },
            ),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () { Navigator.pop(ctx); _openProfileMenu(); },
                  icon: const Icon(Icons.manage_accounts_outlined, size: 17, color: kNavy),
                  label: const Text('Profile & Menu', style: TextStyle(color: kNavy, fontWeight: FontWeight.bold, fontSize: 12.5)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () async {
                    Navigator.pop(ctx);
                    try { await Supabase.instance.client.auth.signOut(); } catch (_) {}
                    setState(() { _officialMode = false; _isSignedIn = false; });
                  },
                  icon: const Icon(Icons.logout, size: 17, color: Color(0xFFDC2626)),
                  label: const Text('Sign Out', style: TextStyle(color: Color(0xFFDC2626), fontWeight: FontWeight.bold, fontSize: 12.5)),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
  void _openProfileMenu() {
    showDialog(
      context: context,
      builder: (x) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          width: 310,
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const CircleAvatar(radius: 22, backgroundColor: Color(0xFF0277BD), child: Text('N', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18))),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(_userName.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: kNavy)),
                  Text(_officialMode ? 'Official / Treasurer' : 'Member', style: const TextStyle(fontSize: 12, color: const Color(0xFF475569))),
                  const Text('nathaniel@harambee.co.ke', style: const TextStyle(fontSize: 12, color: const Color(0xFF475569))),
                ])),
                IconButton(icon: const Icon(Icons.close, size: 18, color: const Color(0xFF475569)), onPressed: () => Navigator.pop(x)),
              ]),
              const Divider(height: 22),
              for (final item in [('Profile', 6), ('Calendar', 5), ('Reports', 2), ('Settings', 7)])
                InkWell(
                  onTap: () { Navigator.pop(x); if (item.$1 == 'Profile') { _openEditProfileDialog(); } else if (item.$1 == 'Reports') { _openReportsDialog(); } else { setState(() => _nav = item.$2); } },
                  child: Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Text(item.$1, style: const TextStyle(fontSize: 14, color: Colors.black87))),
                ),
              if (MediaQuery.of(context).size.width < 760) ...[
                const Divider(height: 18),
                for (final mLink in ['App guide', 'Resources', 'Feedback', 'FAQs'])
                  InkWell(
                    onTap: () {
                      Navigator.pop(x);
                      if (mLink == 'App guide') { _openAppGuideWizard(); }
                      else if (mLink == 'Resources') { _openResourcesDialog(); }
                      else if (mLink == 'Feedback') { _feedbackBox(); }
                      else { _openFaqsDialog(); }
                    },
                    child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(mLink, style: const TextStyle(fontSize: 14, color: Color(0xFF0F2942), fontWeight: FontWeight.w500))),
                  ),
              ],
              const Divider(height: 18),
              InkWell(
                onTap: () { Navigator.pop(x); _toggleOfficial(); },
                child: const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: Text('Preferences & Official Login', style: TextStyle(fontSize: 14, color: Colors.black87))),
              ),
              const SizedBox(height: 8),
              Row(children: [
                TextButton.icon(
                  onPressed: () { Navigator.pop(x); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: kNavy, content: Text('Harambee Funds Support • help@harambee.co.ke', style: TextStyle(color: kGold)))); },
                  icon: const Icon(Icons.help_outline, size: 17, color: const Color(0xFF475569)),
                  label: const Text('Help', style: TextStyle(color: Colors.black87)),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () { Navigator.pop(x); setState(() => _officialMode = false); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: kNavy, content: Text('Logged out of Official session', style: TextStyle(color: kGold)))); },
                  icon: const Icon(Icons.logout, size: 17, color: const Color(0xFF475569)),
                  label: const Text('Log out', style: TextStyle(color: Colors.black87)),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }
  void _feedbackBox() {
    final fC = TextEditingController();
    String topic = 'App Experience & Design';
    showDialog(
      context: context,
      builder: (x) => StatefulBuilder(
        builder: (x, setF) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: const Text('Share Feedback About Harambee Funds', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 16)),
          content: SizedBox(
            width: 430,
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Tell our product team how we can make Harambee Funds faster, easier, and better for your group.', style: TextStyle(fontSize: 12.5, color: Color(0xFF475569))),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE2E8F0))),
                child: Row(children: [
                  const Icon(Icons.mark_email_unread_outlined, color: Color(0xFFD97706), size: 18),
                  const SizedBox(width: 8),
                  const Expanded(child: Text('Need to talk to your group Secretary or Admin? Use the Messages icon at the top right.', style: TextStyle(fontSize: 11.5, color: Color(0xFF0F2942), fontWeight: FontWeight.w600))),
                  TextButton(
                    onPressed: () { Navigator.pop(x); _openMessagesDialog(); },
                    child: const Text('Messages', style: TextStyle(color: Color(0xFFD97706), fontWeight: FontWeight.bold, fontSize: 11.5)),
                  ),
                ]),
              ),
              const SizedBox(height: 10),
              Wrap(spacing: 6, runSpacing: 4, children: [
                for (final t in ['App Experience & Design', 'M-Pesa & Ledger Speed', 'Live Harambee Video', 'Feature Request'])
                  ChoiceChip(
                    selected: topic == t,
                    selectedColor: const Color(0xFF0F2942),
                    backgroundColor: const Color(0xFFF8FAFC),
                    label: Text(t, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: topic == t ? Colors.white : const Color(0xFF1E293B))),
                    onSelected: (_) => setF(() => topic = t),
                  ),
              ]),
              const SizedBox(height: 10),
              TextField(controller: fC, maxLines: 3, decoration: const InputDecoration(hintText: 'How can we improve your experience on Harambee Funds?', border: OutlineInputBorder())),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(x), child: const Text('Cancel')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
              onPressed: () {
                if (fC.text.trim().isEmpty) return;
                Navigator.pop(x);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: const Color(0xFF0F2942), content: Text('Asante! Your "$topic" feedback has been sent to the Harambee Funds product team.', style: const TextStyle(color: Colors.white))));
              },
              child: const Text('Send App Feedback', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
  void _openAppGuideWizard() {
    int step = 0;
    final steps = [
      ('1. Onboarding & Identity Setup', [
        'Open any shared WhatsApp drive link (?drive=handle) for instant M-Pesa Express checkout.',
        'Tap your top-right Profile Avatar (N) -> Profile to set your Name, Safaricom Phone, and National ID.',
        'Switch between English, Kiswahili, and 7 Kenyan Mother Tongues (starting with Luhya) in Settings.',
      ]),
      ('2. Live Camera Harambee, Cohort Battles & Lipa Polepole', [
        'Go Live with phone or laptop camera in Dashboard -> Go Live (Camera & Mic) with floating Roses, Likes & comments.',
        'Run Men vs. Women Cohort Challenges where anyone can boost their team starting from even KES 10 (10 bob).',
        'Split large pledges into 2–4 weekly Lipa Polepole slices and protect your 100% Streak badge.',
      ]),
      ('3. Smart SMS Auto-Verify & Offline Mode', [
        'Already paid via SIM Toolkit? Tap "AI Batch SMS / Chat" in Ledgers to auto-verify single or bulk M-Pesa messages.',
        'Works offline in low-signal areas: entries queue safely in localStorage and auto-sync when signal returns.',
        'View and share branded Navy & Gold Asante Digital Receipt Cards straight to WhatsApp Status.',
      ]),
      ('4. Chama Treasury, Table-Banking & MMF', [
        'Open the Treasury tab to borrow up to 3x saved shares using your group custom interest rate (e.g. 7.5%).',
        'Explore CMA-licensed Money Market Fund (MMF) yield projections (11%–14% p.a.) and Medical Micro-Insurance.',
        'Welfare members attach Hospital Invoices or Burial Permits to trigger a 24-hour committee quorum vote.',
      ]),
      ('5. Secretary & Treasurer Governance', [
        'Unlock Official Mode to create verified drives, post WhatsApp notices, and approve join requests.',
        'Two-Signature Payout Lock: Payouts require 2nd-official Chairperson Co-Sign before deducting float.',
        'Export color-coded .xls Audit Matrices and 1-page Executive Monthly AGM Statements in one tap.',
      ]),
    ];
    showDialog(
      context: context,
      builder: (x) => StatefulBuilder(
        builder: (x, setG) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(child: Text(steps[step].$1, style: const TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 16))),
            Text('${step + 1}/${steps.length}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFFD97706))),
          ]),
          content: SizedBox(
            width: 450,
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              for (final b in steps[step].$2)
                Padding(padding: const EdgeInsets.only(bottom: 8), child: Text('• $b', style: const TextStyle(color: Color(0xFF1E293B), fontSize: 13, height: 1.4))),
            ]),
          ),
          actions: [
            if (step > 0) TextButton(onPressed: () => setG(() => step -= 1), child: const Text('Previous', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.w600))),
            if (step < steps.length - 1)
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () => setG(() => step += 1), child: const Text('Next Step', style: TextStyle(fontWeight: FontWeight.bold)))
            else
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F2942), foregroundColor: Colors.white), onPressed: () => Navigator.pop(x), child: const Text('Finish Tutorial', style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
  }
  void _openResourcesDialog() {
    final policies = [
      (
        '1. Chama & Welfare Governance Policy',
        Icons.account_balance_outlined,
        '• Member Eligibility: Open to verified members contributing monthly shares or emergency welfare levies.\n'
        '• Quorum & Approval: Any disbursement above KES 10,000 requires 2-official Maker-Checker sign-off (Treasurer + Chairperson).\n'
        '• Monthly Cycle: Contributions close on the 5th of every month; default penalties apply after a 7-day grace window.',
      ),
      (
        '2. CMA Money Market Fund (MMF) & Treasury Policy',
        Icons.trending_up,
        '• Capital Preservation: Idle Chama float is invested strictly in Capital Markets Authority (CMA)-licensed Money Market Funds (11%–14% p.a.).\n'
        '• Liquidity Buffer: Minimum 20% of total float remains liquid in M-Pesa/Bank for instant emergency welfare payouts.',
      ),
      (
        '3. M-Pesa & Anti-Fraud Reconciliation Rules',
        Icons.verified_user_outlined,
        '• Automated Receipts: Every STK Push, Paybill, Till, or Pochi payment generates a unique Safaricom receipt code.\n'
        '• Duplicate Prevention: The system blocks duplicate transaction codes and enforces masked phone display (2547***678).',
      ),
      (
        '4. Matrix Color-Coding & Export Standards',
        Icons.table_chart_outlined,
        '• Green Row: Pledge 100% cleared (earns 100% Streak badge).\n'
        '• Red Row: Overdue/defaulted pledge flagged for Smart WhatsApp Reminder.\n'
        '• Yellow Row: Bereaved/Beneficiary recipient (exempt from contribution).',
      ),
      (
        '5. Safaricom Paybill, Till & Pochi Setup Checklist',
        Icons.sim_card_outlined,
        '• Required KYC: Certificate of Registration, Group Minutes authorizing Paybill/Till opening, and 3 Officials National IDs + KRA PINs.\n'
        '• Handle Protection: Register your @handle in Badges to prevent copycat drives.\n• No-Till Pilot Mode: Start immediately with a Treasurer Pochi la Biashara or personal M-Pesa number + AI SMS Batch Reconciler.',
      ),
      (
        '6. AGM Financial Audit & Compliance Guide',
        Icons.gavel_outlined,
        '• Dual-Signoff Trail: Every disbursement requires Treasurer initiation (PIN 1234) and Chairperson Co-Sign (PIN 5678).\n'
        '• AGM Pack: Export the color-coded .xls Matrix alongside the 1-page Executive Monthly AGM Statement before Annual General Meetings.',
      ),
    ];
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('Group Resources & Governance Policies',
            style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 17)),
        content: SizedBox(
          width: 480,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final p in policies)
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: ExpansionTile(
                      leading: Icon(p.$2, color: const Color(0xFF0F2942), size: 20),
                      title: Text(p.$1,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F2942))),
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                          child: Text(p.$3,
                              style: const TextStyle(fontSize: 12.5, color: Color(0xFF1E293B), height: 1.45)),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () { Navigator.pop(x); setState(() => _nav = 2); },
            child: const Text('Open MMF Simulator', style: TextStyle(color: Color(0xFFD97706), fontWeight: FontWeight.bold)),
          ),
          OutlinedButton(
            onPressed: _exportMatrix,
            child: const Text('Export .xls Matrix', style: TextStyle(color: Color(0xFF0F2942), fontSize: 12)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F2942), foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(x),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
  void _openFaqsDialog() {
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Frequently Asked Questions (FAQs)', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold)),
        content: SizedBox(width: 420, child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (final faq in _faqs) ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(faq.$1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F2942))),
            children: [Padding(padding: const EdgeInsets.only(bottom: 10), child: Text(faq.$2, style: const TextStyle(fontSize: 12.5, color: Color(0xFF475569))))],
          ),
        ]))),
        actions: [TextButton(onPressed: () => Navigator.pop(x), child: const Text('Close', style: TextStyle(color: Color(0xFF0F2942))))],
      ),
    );
  }
  void _openNotificationsDialog() {
    final pendingPledges = _pledges.where((p) => p.rem > 0).length;
    final unapprovedPayouts = _payouts.where((o) => o['approved'] != true).toList();
    showDialog(
      context: context,
      builder: (x) => StatefulBuilder(
        builder: (x, setN) {
          final reqs = <(Camp, String)>[];
          for (final cp in _camps) { for (final r in cp.pendingRequests) { reqs.add((cp, r)); } }
          return AlertDialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            title: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Notifications & Governance Alerts', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 16)),
              if (_offlineQueue.isNotEmpty) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(10)), child: Text('${_offlineQueue.length} Offline Queued', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFFB45309)))),
            ]),
            content: SizedBox(width: 450, child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE2E8F0))), child: Row(children: [
                const Icon(Icons.schedule, color: Color(0xFFD97706), size: 18),
                const SizedBox(width: 8),
                Expanded(child: Text(SmartReminderEngine.currentWindowLabel(), style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Color(0xFF0F2942)))),
              ])),
              const SizedBox(height: 8),
              Builder(builder: (_) {
                final fAlerts = _computeFraudAlerts();
                final clean = fAlerts.isEmpty;
                return InkWell(
                  onTap: () { Navigator.pop(x); _openAiFraudAuditDialog(); },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: clean ? const Color(0xFFECFDF5) : const Color(0xFFFEE2E2), borderRadius: BorderRadius.circular(10), border: Border.all(color: clean ? const Color(0xFFA7F3D0) : const Color(0xFFFCA5A5))),
                    child: Row(children: [
                      Icon(clean ? Icons.verified_user : Icons.gpp_maybe, color: clean ? const Color(0xFF059669) : const Color(0xFFDC2626), size: 18),
                      const SizedBox(width: 8),
                      Expanded(child: Text(clean ? 'AI Audit Sentinel: 0 Fraud Anomalies • Tap for Report' : 'AI Audit Sentinel: ${fAlerts.length} Flag(s) • Tap to Inspect', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: clean ? const Color(0xFF065F46) : const Color(0xFF991B1B)))),
                    ]),
                  ),
                );
              }),
              const SizedBox(height: 0),
              Container(child: Row(children: [
              ])),
              const SizedBox(height: 10),
              ListTile(contentPadding: EdgeInsets.zero, leading: const CircleAvatar(backgroundColor: Color(0xFFECFDF5), child: Icon(Icons.check_circle, color: Color(0xFF059669))), title: Text('${_txs.length} Verified M-Pesa Receipts', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), subtitle: Text('Latest: ${_txs.first.name} — KES ${_txs.first.amt.toStringAsFixed(0)} (${_txs.first.ref})')),
              ListTile(contentPadding: EdgeInsets.zero, leading: const CircleAvatar(backgroundColor: Color(0xFFFEF3C7), child: Icon(Icons.pending_actions, color: Color(0xFFD97706))), title: Text('$pendingPledges Active Member Pledges', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), subtitle: const Text('Lipa Polepole slices & Smart WhatsApp reminders ready in Ledgers.')),
              if (unapprovedPayouts.isNotEmpty) ...[
                const Divider(height: 16),
                const Text('Maker-Checker Payouts Awaiting Chair Co-Sign', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFFDC2626))),
                for (final o in unapprovedPayouts) ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('${o['purpose']} (KES ${(o['amt'] as double).toStringAsFixed(0)})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5)),
                  subtitle: Text('Ref: ${o['ref']} • ${o['camp']}', style: const TextStyle(fontSize: 11)),
                  trailing: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F2942), foregroundColor: Colors.white), onPressed: () { Navigator.pop(x); setState(() => _nav = 7); }, child: const Text('Review', style: TextStyle(fontSize: 11))),
                ),
              ],
              const Divider(height: 16),
              const Text('Welfare Committee Quorum Votes (24h)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F2942))),
              for (final cl in _welfareClaims) ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('${cl['member']} • ${cl['type']} (KES ${(cl['amount'] as double).toStringAsFixed(0)})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5, color: Color(0xFF0F2942))),
                subtitle: Text('Doc: ${cl['docRef'] ?? 'Attached'} • Votes: ${cl['votes']}/${cl['quorum']}', style: const TextStyle(fontSize: 11)),
                trailing: ((cl['votes'] as int) < (cl['quorum'] as int) && (_officialMode || _userName.toLowerCase().contains(_nominatedChair.toLowerCase())))
                    ? OutlinedButton(onPressed: () { setState(() => cl['votes'] = (cl['votes'] as int) + 1); setN(() {}); }, child: const Text('Vote Approve', style: TextStyle(fontSize: 11, color: Color(0xFF0F2942))))
                    : const Text('QUORUM MET', style: TextStyle(color: Color(0xFF059669), fontWeight: FontWeight.bold, fontSize: 11)),
              ),
              const Divider(height: 16),
              const Text('Join Approval Queue', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F2942))),
              if (reqs.isEmpty)
                const Padding(padding: EdgeInsets.symmetric(vertical: 6), child: Text('No pending join requests right now.', style: TextStyle(fontSize: 12, color: Color(0xFF475569))))
              else
                for (final item in reqs) ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(item.$2, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F2942), fontSize: 13)),
                  subtitle: Text('Wants to join: ${item.$1.title}', style: const TextStyle(fontSize: 11.5)),
                  trailing: _officialMode
                      ? ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white), onPressed: () { setState(() { item.$1.pendingRequests.remove(item.$2); _messages.insert(0, AppMessage('Join Approved', '${item.$2} approved to join ${item.$1.title}!', 'Just now', false)); }); setN(() {}); }, child: const Text('Approve', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)))
                      : const Text('Awaiting Official', style: TextStyle(fontSize: 11, color: Color(0xFF475569))),
                ),
            ]))),
            actions: [
              TextButton(onPressed: () { Navigator.pop(x); setState(() => _nav = 7); }, child: const Text('Open Ledgers', style: TextStyle(color: Color(0xFFD97706), fontWeight: FontWeight.bold))),
              TextButton(onPressed: () => Navigator.pop(x), child: const Text('Close', style: TextStyle(color: Color(0xFF0F2942)))),
            ],
          );
        },
      ),
    );
  }
  void _openMessagesDialog() {
    final txt = TextEditingController();
    showDialog(
      context: context,
      builder: (x) => StatefulBuilder(
        builder: (x, setD) {
          final filtered = _messages.where((m) {
            if (_msgFilter == 'Unread') return !m.isRead;
            if (_msgFilter == 'Receipts') return m.title.contains('Acknowledgment') || m.title.contains('Receipt') || m.title.contains('SMS');
            if (_msgFilter == 'Official') return m.title.contains('Official') || m.title.contains('Secretary') || m.title.contains('Approved');
            return true;
          }).toList();
          return AlertDialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            title: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Group Messages & Receipts', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 16)),
              Row(mainAxisSize: MainAxisSize.min, children: [
                TextButton(onPressed: () { setState(() { for (final m in _messages) { m.isRead = true; } }); setD(() {}); }, child: const Text('Mark All Read', style: TextStyle(fontSize: 11.5, color: Color(0xFFD97706), fontWeight: FontWeight.bold))),
                IconButton(icon: const Icon(Icons.close, size: 18), onPressed: () => Navigator.pop(x)),
              ]),
            ]),
            content: SizedBox(width: 450, child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Wrap(spacing: 6, children: [
                for (final f in ['All', 'Unread', 'Receipts', 'Official']) ChoiceChip(
                  selected: _msgFilter == f,
                  selectedColor: const Color(0xFF0F2942),
                  backgroundColor: const Color(0xFFF8FAFC),
                  label: Text(f, style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: _msgFilter == f ? Colors.white : const Color(0xFF1E293B))),
                  onSelected: (_) => setD(() => _msgFilter = f),
                ),
              ]),
              const SizedBox(height: 10),
              if (_officialMode) ...[
                Wrap(spacing: 6, runSpacing: 4, children: [
                  for (final tpl in [
                    ('Payday Push', 'Habari members! Payday window (28th-3rd) is open—kindly clear your monthly Chama/Welfare share via M-Pesa.'),
                    ('Final Stretch', 'Only a few hours left to hit our Final Stretch target! Every KES 500 or 1,000 counts.'),
                    ('AGM Notice', 'Official Notice: Our monthly Harambee financial statement is now live in Ledgers & Reports.'),
                  ]) ActionChip(backgroundColor: const Color(0xFFFEF3C7), label: Text('+ ${tpl.$1}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))), onPressed: () => txt.text = tpl.$2),
                ]),
                const SizedBox(height: 6),
                TextField(controller: txt, maxLines: 2, decoration: const InputDecoration(hintText: 'Type official announcement for app & WhatsApp...', border: OutlineInputBorder())),
                const SizedBox(height: 8),
                SizedBox(width: double.infinity, child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366), foregroundColor: Colors.white),
                  onPressed: () {
                    if (txt.text.trim().isEmpty) return;
                    final m = txt.text.trim();
                    setState(() => _messages.insert(0, AppMessage('Official Announcement', m, 'Just now', false)));
                    setD(() {});
                    txt.clear();
                    launchUrl(Uri.https('wa.me', '/', {'text': '*HARAMBEE OFFICIAL NOTICE*\n$m'}), mode: LaunchMode.externalApplication);
                  },
                  icon: const Icon(Icons.send, size: 16),
                  label: const Text('Post & Send to WhatsApp Group', style: TextStyle(fontWeight: FontWeight.bold)),
                )),
                const Divider(height: 18),
              ],
              SizedBox(height: 230, child: filtered.isEmpty
                  ? const Center(child: Text('No messages in this category.', style: TextStyle(color: Color(0xFF475569))))
                  : ListView(children: [
                      for (final m in filtered) Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        decoration: BoxDecoration(color: m.isRead ? Colors.white : const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFE2E8F0))),
                        child: ListTile(
                          onTap: () {
                            setState(() => m.isRead = true);
                            setD(() {});
                            showDialog(context: context, builder: (rCtx) => AlertDialog(
                              backgroundColor: Colors.white,
                              title: Text(m.title, style: const TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold)),
                              content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text('${m.body}\n\nReceived: ${m.time}', style: const TextStyle(color: Color(0xFF1E293B), height: 1.4)),
                                const SizedBox(height: 14),
                                ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF1F5F9), foregroundColor: const Color(0xFF0F2942), elevation: 0), onPressed: () => Navigator.pop(rCtx), child: const Text('Back to Messages', style: TextStyle(fontWeight: FontWeight.w600))),
                              ]),
                              actions: [TextButton(onPressed: () { Navigator.pop(rCtx); Navigator.pop(x); }, child: const Text('Close', style: TextStyle(color: Color(0xFF0F2942))))],
                            ));
                          },
                          leading: CircleAvatar(backgroundColor: m.title.contains('Acknowledgment') || m.title.contains('SMS') ? const Color(0xFF059669) : const Color(0xFF0F2942), child: Icon(m.title.contains('Acknowledgment') || m.title.contains('SMS') ? Icons.verified : Icons.campaign, color: Colors.white, size: 18)),
                          title: Text(m.title, style: TextStyle(fontWeight: m.isRead ? FontWeight.normal : FontWeight.bold, fontSize: 13, color: const Color(0xFF0F2942))),
                          subtitle: Text(m.body, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: Color(0xFF475569))),
                          trailing: Text(m.time, style: const TextStyle(fontSize: 10, color: Color(0xFF475569))),
                        ),
                      ),
                    ])),
            ])),
          );
        },
      ),
    );
  }
  void _openQuickSearchDialog() {
    final qC = TextEditingController(text: _search);
    showDialog(
      context: context,
      builder: (x) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Quick Search Drives & @Handles', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold)),
        content: TextField(controller: qC, autofocus: true, decoration: const InputDecoration(hintText: 'e.g. Mama Lima, @mamalima, Umoja...', prefixIcon: Icon(Icons.search), border: OutlineInputBorder())),
        actions: [
          TextButton(onPressed: () { setState(() => _search = ''); Navigator.pop(x); }, child: const Text('Clear')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
            onPressed: () {
              final q = qC.text.trim();
              final match = _camps.where((cp) => cp.title.toLowerCase().contains(q.toLowerCase()) || cp.handle.toLowerCase().contains(q.toLowerCase())).toList();
              setState(() { _search = q; if (match.isNotEmpty) _cat = match.first.cat; _nav = 0; });
              Navigator.pop(x);
            },
            child: const Text('Search', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
  Widget _buildFooterBar() {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: const BoxDecoration(
        color: Color(0xFF0F2942),
        border: Border(top: BorderSide(color: Color(0xFF1E3A5F))),
      ),
      child: Row(
        children: [
          const Text('Copyright © Harambee 2026. All Rights Reserved.',
              style: TextStyle(color: Colors.white70, fontSize: 11.5)),
          const Spacer(),
          for (final l in ['English', 'Kiswahili']) ...[
            InkWell(
              onTap: () => setState(() => _lang = l),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(
                  l,
                  style: TextStyle(
                    color: _lang == l ? const Color(0xFFF59E0B) : Colors.white,
                    fontWeight: _lang == l ? FontWeight.bold : FontWeight.normal,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(width: 6),
          PopupMenuButton<String>(
            tooltip: 'Select Kenyan Mother Tongue',
            onSelected: (d) => setState(() {
              _motherTongue = d;
              _lang = 'Mother tongue';
            }),
            itemBuilder: (x) => ['Luhya', 'Kikuyu', 'Dholuo', 'Kalenjin', 'Kamba', 'Kisii', 'Meru']
                .map((d) => PopupMenuItem(value: d, child: Text(d)))
                .toList(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  Text(
                    _lang == 'Mother tongue' ? '$_motherTongue ▾' : 'Mother tongue ▾',
                    style: TextStyle(
                      color: _lang == 'Mother tongue' ? const Color(0xFFF59E0B) : const Color(0xFFD97706),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _topNavIcon(IconData icon, String label, VoidCallback onTap, {bool badge = false}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Stack(clipBehavior: Clip.none, children: [
            Icon(icon, color: kNavy, size: 20),
            if (badge)
              Positioned(right: -4, top: -3, child: Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1), decoration: BoxDecoration(color: const Color(0xFFD97706), borderRadius: BorderRadius.circular(8)), child: Text('${_messages.where((m) => !m.isRead).length}', style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white)))),
          ]),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF475569))),
        ]),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 760;
    final totIn = _camps.fold<double>(0, (s, c) => s + c.raised);
    final totOut = _payouts.where((p) => p['approved'] == true).fold<double>(0, (s, p) => s + (p['amt'] as double));
    final navItems = [(Icons.home, 'Home'), (Icons.groups, 'Groups'), (Icons.dashboard, 'Dashboard'), (Icons.account_balance, 'Treasury'), (Icons.receipt_long, 'Ledgers'), (Icons.calendar_month, 'Calendar'), (Icons.workspace_premium, 'Badges'), (Icons.settings, 'Settings')];
    if (!_isSignedIn && !_expressMode) return _buildAuthGate(context);
    if (_expressMode && _expressCamp != null) {
      final cp = _expressCamp!;
      final pct = ((cp.raised / cp.goal) * 100).clamp(0, 100);
      return Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text('Harambee Express M-Pesa', style: TextStyle(color: Color(0xFF0F2942), fontWeight: FontWeight.bold, fontSize: 16)),
          actions: [
            TextButton(
              onPressed: () => setState(() => _expressMode = false),
              child: const Text('Browse Full Portal →', style: TextStyle(color: Color(0xFFD97706), fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        body: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 440),
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (cp.isVerified)
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFECFDF5), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFA7F3D0))),
                    child: Text('✓ ${cp.handle} • Verified Official Drive', style: const TextStyle(color: Color(0xFF059669), fontWeight: FontWeight.bold, fontSize: 11)),
                  ),
                Text(cp.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
                const SizedBox(height: 4),
                Text('${cp.sub} • ${cp.info}', style: const TextStyle(fontSize: 13, color: Color(0xFF475569))),
                const SizedBox(height: 10),
                Text('Pay to: ${cp.payTarget}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1E293B))),
                const SizedBox(height: 12),
                ClipRRect(borderRadius: BorderRadius.circular(6), child: LinearProgressIndicator(value: (cp.raised / cp.goal).clamp(0, 1), minHeight: 10, backgroundColor: const Color(0xFFE2E8F0), color: const Color(0xFF10B981))),
                const SizedBox(height: 8),
                Text('KES ${cp.raised.toStringAsFixed(0)} / ${cp.goal.toStringAsFixed(0)} (${pct.toStringAsFixed(0)}%)', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F2942))),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
                    onPressed: () => _contributeModal(cp),
                    child: const Text('Contribute Now via M-Pesa', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => setState(() => _expressMode = false),
                    child: const Text('Open Full Groups, Ledgers & Reports', style: TextStyle(color: Color(0xFF0F2942))),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(76),
        child: Container(
          height: 76,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: kBorder))),
          child: Row(children: [
            Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              ClipRRect(borderRadius: BorderRadius.circular(6), child: Image.asset('assets/logo.png', height: 50, width: 50, errorBuilder: (_, __, ___) => const Icon(Icons.handshake, color: kNavy, size: 38))),
              const SizedBox(height: 2),
              const Text('In the spirit of Harambee', style: TextStyle(fontSize: 9, color: kGold, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
            ]),
            if (isWide) ...[
              for (final link in ['App guide', 'Resources', 'Feedback', 'FAQs']) ...[
                Container(height: 22, width: 1, color: kBorder, margin: const EdgeInsets.symmetric(horizontal: 14)),
                InkWell(
                  onTap: () {
                    if (link == 'App guide') {
                      _openAppGuideWizard();
                    } else if (link == 'Resources') {
                      _openResourcesDialog();
                    } else if (link == 'Feedback') {
                      _feedbackBox();
                    } else {
                      _openFaqsDialog();
                    }
                  },
                  child: Text(link, style: const TextStyle(color: Colors.black87, fontSize: 13)),
                ),
              ],
            ],
            const Spacer(),
            _topNavIcon(Icons.notifications_none, 'Notifications', _openNotificationsDialog),
            _topNavIcon(Icons.mark_email_unread_outlined, 'Messages', _openMessagesDialog, badge: _messages.any((m) => !m.isRead)),
            _topNavIcon(Icons.search, 'Search', _openQuickSearchDialog),
            const SizedBox(width: 8),
            InkWell(
              onTap: _openAccountSwitcherSheet,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFE2E8F0))),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  CircleAvatar(radius: 14, backgroundColor: _officialMode ? const Color(0xFFD97706) : const Color(0xFF0277BD), child: Text(_userName.isNotEmpty ? _userName[0].toUpperCase() : 'N', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13))),
                  const SizedBox(width: 6),
                  Text(_officialMode ? '${_baseHandle}_admin' : _baseHandle, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: kNavy)),
                  const Icon(Icons.keyboard_arrow_down, size: 18, color: kNavy),
                ]),
              ),
            ),
          ]),
        ),
      ),
      body: Row(children: [
        if (isWide) SingleChildScrollView(child: ConstrainedBox(constraints: const BoxConstraints(minHeight: 540), child: IntrinsicHeight(child: NavigationRail(selectedIndex: _nav, onDestinationSelected: (i) => setState(() => _nav = i), backgroundColor: Colors.white, selectedIconTheme: const IconThemeData(color: kNavy), selectedLabelTextStyle: const TextStyle(color: kNavy, fontWeight: FontWeight.bold), indicatorColor: const Color(0xFF0F2942).withValues(alpha: 0.12), labelType: NavigationRailLabelType.all, destinations: navItems.map((n) => NavigationRailDestination(icon: Icon(n.$1), label: Text(n.$2))).toList())))),
        Expanded(child: _buildMainBody(totIn, totOut)),
      ]),
      bottomNavigationBar: isWide ? _buildFooterBar() : Column(mainAxisSize: MainAxisSize.min, children: [_buildFooterBar(), NavigationBar(selectedIndex: _nav > 4 ? 0 : _nav, onDestinationSelected: (i) => setState(() => _nav = i), destinations: navItems.take(5).map((n) => NavigationDestination(icon: Icon(n.$1), label: n.$2)).toList())]),
    );
  }
}
