import 'package:flutter/material.dart';
class LiveChatOverlay extends StatefulWidget {
  final String userName;
  final VoidCallback onSendGift;
  final VoidCallback onLike;
  final List<Map<String, String>> messages;
  final ValueChanged<String> onPostComment;
  const LiveChatOverlay({
    super.key,
    required this.userName,
    required this.onSendGift,
    required this.onLike,
    required this.messages,
    required this.onPostComment,
  });
  @override
  State<LiveChatOverlay> createState() => _LiveChatOverlayState();
}
class _LiveChatOverlayState extends State<LiveChatOverlay> {
  final _txtC = TextEditingController();
  void _submit() {
    final t = _txtC.text.trim();
    if (t.isEmpty) return;
    widget.onPostComment(t);
    _txtC.clear();
  }
  @override
  Widget build(BuildContext context) {
    final recent = widget.messages.length > 4
        ? widget.messages.sublist(widget.messages.length - 4)
        : widget.messages;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final m in recent)
          Container(
            margin: const EdgeInsets.only(bottom: 4),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.48),
              borderRadius: BorderRadius.circular(14)),
            child: RichText(text: TextSpan(
              style: const TextStyle(fontSize: 11.5, color: Colors.white),
              children: [
                TextSpan(text: '${m['user']}: ',
                  style: const TextStyle(fontWeight: FontWeight.bold,
                    color: Color(0xFFFDE047))),
                TextSpan(text: m['text'] ?? ''),
              ],
            )),
          ),
        const SizedBox(height: 6),
        Row(children: [
          Expanded(child: SizedBox(height: 38, child: TextField(
            controller: _txtC,
            onSubmitted: (_) => _submit(),
            style: const TextStyle(color: Colors.white, fontSize: 12),
            decoration: InputDecoration(
              hintText: 'Say something in the Harambee...',
              hintStyle: const TextStyle(color: Colors.white70, fontSize: 11.5),
              filled: true, fillColor: Colors.black.withValues(alpha: 0.55),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none),
              suffixIcon: IconButton(icon: const Icon(Icons.send,
                color: Color(0xFFFDE047), size: 16), onPressed: _submit),
            ),
          ))),
          const SizedBox(width: 6),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD97706),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8)),
            onPressed: widget.onSendGift,
            icon: const Icon(Icons.volunteer_activism, size: 14),
            label: const Text('Gift KES', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 4),
          IconButton(
            style: IconButton.styleFrom(backgroundColor: Colors.black54),
            onPressed: widget.onLike,
            icon: const Icon(Icons.favorite, color: Colors.pinkAccent, size: 18),
          ),
        ]),
      ],
    );
  }
}
