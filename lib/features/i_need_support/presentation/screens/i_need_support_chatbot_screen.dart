import 'package:flutter/material.dart';
import 'dart:async';
import 'package:noise_meter/noise_meter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/features/shared/data/services/chat_service.dart';
import '../widgets/chatbot_widgets.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key, this.hideBottomNav = false});

  final bool hideBottomNav;

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final List<Map<String, dynamic>> _messages = [];
  final ChatService _chatService = ChatService();
  bool _isTyping = false;

  bool _isRecording = false;
  int _recordingDuration = 0;
  Timer? _recordingTimer;
  List<double> _waveformHeights = List.generate(30, (_) => 20.0);

  NoiseMeter? _noiseMeter;
  StreamSubscription<NoiseReading>? _noiseSubscription;

  // ─── Lifecycle ─────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _addWelcomeMessage();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _recordingTimer?.cancel();
    _noiseSubscription?.cancel();
    super.dispose();
  }

  // ─── Message Logic ──────────────────────────────────────────────────────────

  void _addWelcomeMessage() {
    setState(() {
      _messages.add({
        'isUser': false,
        'text': "Hello toka! I'm here to listen. How are you feeling today?",
        'time': DateTime.now(),
      });
    });
  }

  void _sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add({'isUser': true, 'text': text, 'time': DateTime.now()});
      _isTyping = true;
    });
    _messageController.clear();
    _scrollToBottom();

    final result = await _chatService.askAiAssistant(userMessage: text.trim());

    if (mounted) {
      setState(() {
        _isTyping = false;
        if (result['success'] == true) {
          final data = result['data'];
          final reply = data is Map
              ? (data['reply'] ?? data['Reply'] ?? data['message'] ?? data['Message'])
              : null;
          _messages.add({
            'isUser': false,
            'text': reply?.toString() ?? "I'm not sure how to respond to that.",
            'time': DateTime.now(),
          });
        } else {
          _messages.add({
            'isUser': false,
            'text': "Sorry, I'm having trouble connecting right now.",
            'time': DateTime.now(),
          });
        }
      });
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // ─── Recording Logic ────────────────────────────────────────────────────────

  Future<void> _startRecording() async {
    if (_isRecording) {
      _stopRecording();
      return;
    }

    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Microphone permission required')),
        );
      }
      return;
    }

    setState(() {
      _isRecording = true;
      _recordingDuration = 0;
      _waveformHeights = List.generate(30, (_) => 20.0);
    });

    _recordingTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _recordingDuration++);
    });

    _noiseMeter = NoiseMeter();
    _noiseSubscription = _noiseMeter!.noise.listen(
      (NoiseReading reading) {
        if (!mounted || !_isRecording) return;
        final meanDecibel = reading.meanDecibel;
        double baseHeight = 15.0;
        if (meanDecibel > 30) {
          baseHeight = (15.0 + (meanDecibel - 30) * 1.8).clamp(0.0, 65.0);
        }
        setState(() {
          final now = DateTime.now().millisecondsSinceEpoch;
          final center = 30 ~/ 2;
          _waveformHeights = List.generate(30, (index) {
            final distanceFromCenter = (index - center).abs();
            final edgeFactor = 1.0 - (distanceFromCenter / center) * 0.4;
            final wave = (now ~/ 60 + index * 3) % 12 / 12;
            final variation = 0.6 + wave * 0.4;
            return (baseHeight * edgeFactor * variation).clamp(10.0, 70.0);
          });
        });
      },
      onError: (_) => _stopRecording(),
    );
  }

  void _stopRecording() {
    _recordingTimer?.cancel();
    _noiseSubscription?.cancel();
    setState(() {
      _isRecording = false;
      _recordingDuration = 0;
      _waveformHeights = List.generate(30, (_) => 20.0);
    });
  }

  String _formatDuration(int seconds) {
    final mins = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  // ─── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  const ChatbotHeader(),
                  if (_messages.isEmpty)
                    ChatbotWelcomeView(onSendMessage: _sendMessage),
                  if (_messages.isNotEmpty)
                    Expanded(
                      child: ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        itemCount: _messages.length + (_isTyping ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == _messages.length) {
                            return const ChatbotTypingIndicator();
                          }
                          return ChatbotMessageBubble(
                            message: _messages[index],
                            onSendMessage: _sendMessage,
                          );
                        },
                      ),
                    ),
                  if (_messages.isNotEmpty)
                    ChatbotQuickActionsBar(onSendMessage: _sendMessage),
                  ChatbotInputBar(
                    controller: _messageController,
                    onSend: _sendMessage,
                    onRecord: _startRecording,
                  ),
                ],
              ),
              if (_isRecording)
                Positioned.fill(
                  child: Container(
                    color: AppColors.textDark.withValues(alpha: 0.5),
                    child: Center(
                      child: ChatbotRecordingOverlay(
                        recordingDuration: _recordingDuration,
                        waveformHeights: _waveformHeights,
                        onStop: _stopRecording,
                        formatDuration: _formatDuration,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
