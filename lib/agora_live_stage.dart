import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'native_live.dart';
const String kAgoraTempToken = String.fromEnvironment('AGORA_TOKEN', defaultValue: '');
const String kAgoraAppId = String.fromEnvironment(
  'AGORA_APP_ID', defaultValue: '8062b59c9cc146228616d2b9b2f7eae7');
class AgoraLiveStage extends StatefulWidget {
  final String channelName;
  final bool isBroadcaster;
  final String hostName;
  const AgoraLiveStage({
    super.key,
    required this.channelName,
    required this.isBroadcaster,
    required this.hostName,
  });
  @override
  State<AgoraLiveStage> createState() => _AgoraLiveStageState();
}
class _AgoraLiveStageState extends State<AgoraLiveStage> {
  RtcEngine? _engine;
  int? _remoteUid;
  bool _ready = false;
  bool _muted = false;
  @override
  void initState() {
    super.initState();
    _initAgora();
  }
  Future<void> _initAgora() async {
    if (kAgoraAppId == 'YOUR_AGORA_APP_ID' || kAgoraAppId.isEmpty) return;
    try {
      final eng = createAgoraRtcEngine();
      await eng.initialize(const RtcEngineContext(
        appId: kAgoraAppId,
        channelProfile: ChannelProfileType.channelProfileLiveBroadcasting,
      ));
      eng.registerEventHandler(RtcEngineEventHandler(
        onJoinChannelSuccess: (_, __) {
          if (mounted) setState(() => _ready = true);
        },
        onUserJoined: (_, uid, __) {
          if (mounted) setState(() => _remoteUid = uid);
        },
        onUserOffline: (_, uid, __) {
          if (mounted && _remoteUid == uid) setState(() => _remoteUid = null);
        },
      ));
      await eng.setClientRole(
        role: widget.isBroadcaster
            ? ClientRoleType.clientRoleBroadcaster
            : ClientRoleType.clientRoleAudience,
      );
      await eng.enableVideo();
      if (widget.isBroadcaster) await eng.startPreview();
      final cleanCh = widget.channelName.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
      await eng.joinChannel(
        token: kAgoraTempToken,
        channelId: 'harambeelive',
        uid: 1001,
        options: const ChannelMediaOptions(),
      );
      _engine = eng;
    } catch (_) {}
  }
  @override
  void dispose() {
    _engine?.leaveChannel();
    _engine?.release();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (_engine == null || !_ready || kAgoraTempToken.isEmpty) {
      return buildNativeCameraView(widget.isBroadcaster, widget.hostName);
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(children: [
        Positioned.fill(
          child: widget.isBroadcaster
              ? AgoraVideoView(controller: VideoViewController(
                  rtcEngine: _engine!, canvas: const VideoCanvas(uid: 0)))
              : (_remoteUid != null
                  ? AgoraVideoView(controller: VideoViewController.remote(
                      rtcEngine: _engine!,
                      canvas: VideoCanvas(uid: _remoteUid),
                      connection: RtcConnection(channelId: widget.channelName.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').isEmpty ? 'harambeelive' : widget.channelName.replaceAll(RegExp(r'[^a-zA-Z0-9]'), ''))))
                  : buildNativeCameraView(false, widget.hostName)),
        ),
        if (widget.isBroadcaster)
          Positioned(top: 10, right: 10, child: IconButton(
            style: IconButton.styleFrom(backgroundColor: Colors.black54),
            onPressed: () {
              setState(() => _muted = !_muted);
              _engine?.muteLocalAudioStream(_muted);
            },
            icon: Icon(_muted ? Icons.mic_off : Icons.mic, color: Colors.white),
          )),
      ]),
    );
  }
}
