import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';

// ─── Attachment Model ────────────────────────────────────────────────────────

enum AttachmentType { image, file }

class ChatAttachment {
  final String name;
  final String path;
  final AttachmentType type;

  const ChatAttachment({
    required this.name,
    required this.path,
    required this.type,
  });
}

// Claude-inspired color palette
class _C {
  static const bg = Color.fromARGB(255, 232, 236, 245);
  static const card = Colors.white;
  static const text = Color(0xFF1A1D21);
  static const muted = Color(0xFF8C959D);
  static const inputBg = Colors.white;
  static const accent = Color(0xFF1E3A5F);
  static const blue = Color(0xFF2B7EC2);
  static const border = Color(0xFFE5E0D8);
}

class ChatMessage {
  final String role;
  final String text;
  final List<ChatAttachment> attachments;

  ChatMessage({
    required this.role,
    required this.text,
    List<ChatAttachment>? attachments,
  }) : attachments = attachments ?? const [];
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatAttachment> _attachments = [];
  bool _typing = false;
  bool _recording = false;
  bool _voiceMode = false;

  // Voice services
  final stt.SpeechToText _speech = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();
  bool _speechAvailable = false;

  @override
  void initState() {
    super.initState();
    _initVoice();
  }

  Future<void> _initVoice() async {
    _speechAvailable = await _speech.initialize(
      onError: (error) => debugPrint('Speech error: $error'),
      onStatus: (status) => debugPrint('Speech status: $status'),
    );
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
    // iOS needs playAndRecord so STT + TTS can share the audio session
    await _tts.setIosAudioCategory(IosTextToSpeechAudioCategory.playAndRecord, [
      IosTextToSpeechAudioCategoryOptions.defaultToSpeaker,
      IosTextToSpeechAudioCategoryOptions.allowBluetooth,
    ]);
    if (mounted) setState(() {});
  }

  void _send(String text) {
    final t = text.trim();
    final hasAttachments = _attachments.isNotEmpty;
    if (t.isEmpty && !hasAttachments) return;

    final sentAttachments = List<ChatAttachment>.from(_attachments);

    setState(() {
      _messages.add(
        ChatMessage(role: 'user', text: t, attachments: sentAttachments),
      );
      _attachments.clear();
      _typing = true;
    });
    _controller.clear();
    _scrollToBottom();
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      setState(() {
        _messages.add(ChatMessage(role: 'bot', text: _getBotResponse(t)));
        _typing = false;
      });
      _scrollToBottom();
    });
  }

  String _getBotResponse(String input) {
    final lower = input.toLowerCase();
    // Headache / migraine
    if (lower.contains('headache') || lower.contains('migraine')) {
      return 'Based on your profile, headaches could relate to Amlodipine.\n\n• Monitor blood pressure\n• Stay hydrated\n• Rest in quiet, dark room\n\nIf persistent 24+ hrs, see Dr. Mensah.';
    }
    // Blood sugar / glucose / diabetes
    if (lower.contains('sugar') ||
        lower.contains('glucose') ||
        lower.contains('diabetes')) {
      return 'Last blood sugar: Feb 10 — 142 mg/dL (elevated). HbA1c: 7.2%.\n\nTake Metformin 500mg with meals, 2x daily. Next refill: Feb 15.\n\nSchedule a diabetes check-up?';
    }
    // Appointments / booking
    if (lower.contains('appointment') || lower.contains('book')) {
      return 'Available appointments:\n\n• Dr. Ama Mensah (GP) — 0.8km, GH₵ 45\n• Dr. Kwame Asante (Cardiology) — 1.2km, GH₵ 80\n\nWhich would you prefer?';
    }
    // Blood pressure / hypertension
    if (lower.contains('blood pressure') ||
        lower.contains('hypertension') ||
        lower.contains('bp')) {
      return 'Your latest BP reading: 138/88 mmHg (slightly elevated).\n\n• Current medication: Amlodipine 5mg daily\n• Reduce salt intake to under 5g/day\n• Aim for 30 min of exercise daily\n\nNext check-up with Dr. Mensah on March 10.';
    }
    // Fever / temperature
    if (lower.contains('fever') ||
        lower.contains('temperature') ||
        lower.contains('hot')) {
      return 'For fever management:\n\n• Take Paracetamol 500mg every 6 hours\n• Drink plenty of fluids\n• Rest and monitor temperature\n\nIf fever exceeds 39°C or lasts more than 3 days, please visit the nearest clinic.';
    }
    // Medication / drugs / pills
    if (lower.contains('medication') ||
        lower.contains('medicine') ||
        lower.contains('drug') ||
        lower.contains('pill')) {
      return 'Your current medications:\n\n• Amlodipine 5mg — once daily (blood pressure)\n• Metformin 500mg — twice daily with meals (diabetes)\n• Aspirin 75mg — once daily (heart health)\n\nNext refill due: March 15. Would you like to set a reminder?';
    }
    // Insurance / NHIS
    if (lower.contains('insurance') ||
        lower.contains('nhis') ||
        lower.contains('coverage')) {
      return 'Your NHIS insurance is active.\n\n• Plan: National Standard\n• Card No: GHA-2847-XXXX\n• Renewal: June 2026\n• Covers: OPD, prescriptions, emergency care\n\nWould you like to see covered facilities near you?';
    }
    // Sleep
    if (lower.contains('sleep') ||
        lower.contains('insomnia') ||
        lower.contains('tired')) {
      return 'Tips for better sleep:\n\n• Maintain a regular sleep schedule\n• Avoid screens 1 hour before bed\n• Limit caffeine after 2 PM\n• Keep your room cool and dark\n\nYour Amlodipine can sometimes affect sleep. Mention this to Dr. Mensah at your next visit.';
    }
    // Stomach / digestion
    if (lower.contains('stomach') ||
        lower.contains('belly') ||
        lower.contains('nausea') ||
        lower.contains('vomit') ||
        lower.contains('diarrhea')) {
      return 'For stomach discomfort:\n\n• Stay hydrated with ORS or clear fluids\n• Eat light meals — rice, bananas, toast\n• Avoid spicy or greasy foods\n\nMetformin can sometimes cause stomach upset. If symptoms persist beyond 48 hours, see a doctor.';
    }
    // Cold / flu / cough
    if (lower.contains('cold') ||
        lower.contains('flu') ||
        lower.contains('cough') ||
        lower.contains('sneez') ||
        lower.contains('sore throat')) {
      return 'For cold and flu symptoms:\n\n• Rest and stay hydrated\n• Warm salt water gargle for sore throat\n• Paracetamol 500mg for aches and fever\n• Honey and lemon tea can soothe coughs\n\nIf you develop difficulty breathing or symptoms worsen after 5 days, seek medical attention.';
    }
    // Exercise / fitness
    if (lower.contains('exercise') ||
        lower.contains('fitness') ||
        lower.contains('workout') ||
        lower.contains('walk')) {
      return 'Recommended exercise for your profile:\n\n• 30 min brisk walking daily\n• Light stretching in the morning\n• Avoid heavy lifting with current BP levels\n\nRegular exercise helps manage both blood pressure and blood sugar. Track your steps in the Health Wallet!';
    }
    // Diet / nutrition / food
    if (lower.contains('diet') ||
        lower.contains('food') ||
        lower.contains('eat') ||
        lower.contains('nutrition')) {
      return 'Dietary recommendations:\n\n• Increase vegetables and whole grains\n• Limit salt to under 5g/day\n• Choose lean proteins — fish, beans, chicken\n• Reduce sugary drinks and processed foods\n• Eat Metformin with meals to reduce side effects\n\nWould you like a personalized meal plan?';
    }
    // Emergency / urgent
    if (lower.contains('emergency') ||
        lower.contains('urgent') ||
        lower.contains('chest pain') ||
        lower.contains('breathing')) {
      return 'If this is a medical emergency, please call 112 or visit the nearest hospital immediately.\n\nNearest emergency facilities:\n\n• Korle-Bu Teaching Hospital — 2.1km\n• Ridge Hospital — 3.4km\n• 37 Military Hospital — 4.0km\n\nDo not delay seeking help for chest pain or difficulty breathing.';
    }
    // Lab results / tests
    if (lower.contains('lab') ||
        lower.contains('test') ||
        lower.contains('result')) {
      return 'Your recent lab results:\n\n• Blood Sugar (Feb 10): 142 mg/dL — elevated\n• HbA1c (Jan 28): 7.2% — above target\n• Cholesterol (Jan 28): 210 mg/dL — borderline\n• Creatinine (Jan 28): 0.9 mg/dL — normal\n\nDr. Mensah recommends a follow-up test in April.';
    }
    // Greeting
    if (lower.contains('hello') ||
        lower.contains('hi') ||
        lower.contains('hey') ||
        lower.contains('good morning') ||
        lower.contains('good afternoon') ||
        lower.contains('good evening')) {
      return 'Hello! I\'m your Health Assistant. I can help you with:\n\n• Checking symptoms\n• Medication reminders\n• Lab results and history\n• Booking appointments\n• Diet and exercise tips\n\nWhat would you like to know?';
    }
    // Thank you
    if (lower.contains('thank') || lower.contains('thanks')) {
      return 'You\'re welcome! I\'m always here to help with your health needs. Is there anything else you\'d like to know?';
    }
    // How are you / status
    if (lower.contains('how are you') || lower.contains('how do you do')) {
      return 'I\'m doing great, thank you for asking! More importantly, how are you feeling today? Let me know if you have any health questions.';
    }
    // Default
    return 'I can help with symptom checking, medication info, lab results, appointments, insurance, diet, exercise, and more. What would you like to know?';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    _speech.stop();
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_voiceMode) {
      return Scaffold(
        backgroundColor: _C.bg,
        body: SafeArea(
          child: _VoiceModeScreen(
            speech: _speech,
            tts: _tts,
            speechAvailable: _speechAvailable,
            getBotResponse: _getBotResponse,
            onStop: (spokenText) {
              setState(() => _voiceMode = false);
              if (spokenText.isNotEmpty) _send(spokenText);
            },
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: Column(
          children: [
            const _TopBar(),
            Expanded(
              child: _messages.isNotEmpty || _typing
                  ? _buildConversation()
                  : const _EmptyChatState(),
            ),
            if (_recording)
              _RecordingBar(
                onCancel: () => setState(() => _recording = false),
                onSend: (text) {
                  setState(() => _recording = false);
                  _send(text);
                },
              )
            else
              _ChatInput(
                controller: _controller,
                attachments: _attachments,
                onSend: _send,
                onAttach: (items) => setState(() => _attachments.addAll(items)),
                onRemoveAttachment: (i) =>
                    setState(() => _attachments.removeAt(i)),
                onMicTap: () => setState(() => _recording = true),
                onVoiceModeTap: () => setState(() => _voiceMode = true),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildConversation() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      itemCount: _messages.length + (_typing ? 1 : 0),
      itemBuilder: (context, index) {
        if (_typing && index == _messages.length) {
          return const _TypingBubble();
        }
        final m = _messages[index];
        return _MessageBubble(message: m);
      },
    );
  }
}

// ─── Top Bar ────────────────────────────────────────────────────────────────

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, color: _C.text, size: 26),
          ),
          const Spacer(),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Healt Assistant',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: _C.text,
                ),
              ),
            ],
          ),
          const Spacer(),
          // const Icon(Icons.smart_toy_outlined, color: _C.text, size: 26),
        ],
      ),
    );
  }
}

// ─── Empty Chat State ───────────────────────────────────────────────────────

class _EmptyChatState extends StatelessWidget {
  const _EmptyChatState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _StarburstIcon(),
          const SizedBox(height: 24),
          Text(
            _getGreeting(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: _C.text,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'How can I help you this\nmorning?';
    if (hour < 17) return 'How can I help you this\nafternoon?';
    return 'How can I help you this\nevening?';
  }
}

// ─── Starburst Icon ─────────────────────────────────────────────────────────

class _StarburstIcon extends StatelessWidget {
  const _StarburstIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 56,
      child: CustomPaint(
        painter: _StarburstPainter(),
        size: const Size(56, 56),
      ),
    );
  }
}

class _StarburstPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = _C.accent
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    const int rays = 12;
    const double innerRadius = 4;
    const double outerRadius = 24;

    for (int i = 0; i < rays; i++) {
      final angle = (i * 2 * math.pi) / rays - math.pi / 2;
      final start = Offset(
        center.dx + innerRadius * math.cos(angle),
        center.dy + innerRadius * math.sin(angle),
      );
      final end = Offset(
        center.dx + outerRadius * math.cos(angle),
        center.dy + outerRadius * math.sin(angle),
      );
      canvas.drawLine(start, end, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── Message Bubble ─────────────────────────────────────────────────────────

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isBot = message.role == 'bot';
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isBot
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isBot)
            Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: _C.accent,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Text(
                'C',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          if (isBot) const SizedBox(width: 10),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isBot ? _C.card : _C.accent,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isBot ? 6 : 18),
                  bottomRight: Radius.circular(isBot ? 18 : 6),
                ),
                border: isBot ? Border.all(color: _C.border, width: 1) : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ── Attachment images / files ──
                  if (message.attachments.isNotEmpty) ...[
                    ...message.attachments.map<Widget>((a) {
                      if (a.type == AttachmentType.image) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              File(a.path),
                              width: 200,
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      } else {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isBot
                                  ? _C.bg
                                  : Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.insert_drive_file_rounded,
                                  size: 18,
                                  color: isBot ? _C.accent : Colors.white70,
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    a.name,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: isBot ? _C.text : Colors.white,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    }),
                  ],
                  // ── Text ──
                  if (message.text.isNotEmpty)
                    Text(
                      message.text,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: isBot ? _C.text : Colors.white,
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (!isBot) const SizedBox(width: 40),
        ],
      ),
    );
  }
}

// ─── Typing Bubble ──────────────────────────────────────────────────────────

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: _C.accent,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              'C',
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: _C.card,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _C.border, width: 1),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Dot(),
                SizedBox(width: 6),
                _Dot(),
                SizedBox(width: 6),
                _Dot(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatefulWidget {
  const _Dot();

  @override
  State<_Dot> createState() => _DotState();
}

class _DotState extends State<_Dot> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(
      begin: 0.3,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: _C.muted.withValues(alpha: _animation.value),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}

// ─── Chat Input ─────────────────────────────────────────────────────────────

class _ChatInput extends StatelessWidget {
  final TextEditingController controller;
  final List<ChatAttachment> attachments;
  final void Function(String) onSend;
  final void Function(List<ChatAttachment>) onAttach;
  final void Function(int) onRemoveAttachment;
  final VoidCallback? onMicTap;
  final VoidCallback? onVoiceModeTap;

  const _ChatInput({
    required this.controller,
    required this.attachments,
    required this.onSend,
    required this.onAttach,
    required this.onRemoveAttachment,
    this.onMicTap,
    this.onVoiceModeTap,
  });

  Future<void> _pickPhotos(BuildContext ctx) async {
    Navigator.pop(ctx);
    final picker = ImagePicker();
    final images = await picker.pickMultiImage();
    if (images.isNotEmpty) {
      onAttach(
        images
            .map(
              (f) => ChatAttachment(
                name: f.name,
                path: f.path,
                type: AttachmentType.image,
              ),
            )
            .toList(),
      );
    }
  }

  Future<void> _takePhoto(BuildContext ctx) async {
    Navigator.pop(ctx);
    final picker = ImagePicker();
    final photo = await picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      onAttach([
        ChatAttachment(
          name: photo.name,
          path: photo.path,
          type: AttachmentType.image,
        ),
      ]);
    }
  }

  Future<void> _pickFiles(BuildContext ctx) async {
    Navigator.pop(ctx);
    final result = await FilePicker.platform.pickFiles(allowMultiple: true);
    if (result != null && result.files.isNotEmpty) {
      onAttach(
        result.files
            .where((f) => f.path != null)
            .map(
              (f) => ChatAttachment(
                name: f.name,
                path: f.path!,
                type: AttachmentType.file,
              ),
            )
            .toList(),
      );
    }
  }

  void _showAddMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return Align(
          alignment: Alignment.bottomLeft,
          child: Container(
            margin: const EdgeInsets.fromLTRB(20, 0, 0, 100),
            width: 220,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 20,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                shrinkWrap: true,
                children: [
                  _AddMenuItem(
                    icon: Icons.photo_library_outlined,
                    label: 'Add photos',
                    onTap: () => _pickPhotos(ctx),
                  ),
                  _AddMenuItem(
                    icon: Icons.camera_alt_outlined,
                    label: 'Take photo',
                    onTap: () => _takePhoto(ctx),
                  ),
                  _AddMenuItem(
                    icon: Icons.attach_file_rounded,
                    label: 'Add files',
                    onTap: () => _pickFiles(ctx),
                  ),
                  _AddMenuItem(
                    icon: Icons.medication_outlined,
                    label: 'Medication info',
                    onTap: () {
                      Navigator.pop(ctx);
                      onSend('Tell me about my medications');
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      color: _C.bg,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 6, 16, 12),
        decoration: BoxDecoration(
          color: _C.inputBg,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Attachment previews ──
            if (attachments.isNotEmpty) ...[
              SizedBox(
                height: 80,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(top: 8, bottom: 4),
                  itemCount: attachments.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final a = attachments[index];
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        if (a.type == AttachmentType.image)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              File(a.path),
                              width: 68,
                              height: 68,
                              fit: BoxFit.cover,
                            ),
                          )
                        else
                          Container(
                            width: 68,
                            height: 68,
                            decoration: BoxDecoration(
                              color: _C.bg,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: _C.border),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.insert_drive_file_outlined,
                                  size: 24,
                                  color: _C.muted,
                                ),
                                const SizedBox(height: 2),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                  child: Text(
                                    a.name,
                                    style: const TextStyle(
                                      fontSize: 9,
                                      color: _C.muted,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        // Remove button
                        Positioned(
                          top: -6,
                          right: -6,
                          child: GestureDetector(
                            onTap: () => onRemoveAttachment(index),
                            child: Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                color: _C.text,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1.5,
                                ),
                              ),
                              child: const Icon(
                                Icons.close,
                                size: 12,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 4),
            ],
            TextField(
              controller: controller,
              style: const TextStyle(color: _C.text, fontSize: 16),
              maxLines: null,
              minLines: 1,
              textInputAction: TextInputAction.send,
              onSubmitted: (text) => onSend(text),
              decoration: InputDecoration(
                hintText: attachments.isNotEmpty
                    ? 'Add a message...'
                    : 'Chat with Claude...',
                hintStyle: const TextStyle(color: _C.muted, fontSize: 16),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
                isDense: true,
                filled: false,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                GestureDetector(
                  onTap: () => _showAddMenu(context),
                  child: const Icon(Icons.add, color: _C.text, size: 28),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: onMicTap,
                  child: Icon(
                    Icons.mic_none_rounded,
                    color: Colors.grey[700],
                    size: 26,
                  ),
                ),
                const SizedBox(width: 14),
                GestureDetector(
                  onTap: onVoiceModeTap,
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: const BoxDecoration(
                      color: _C.text,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.graphic_eq_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Add Menu Item ───────────────────────────────────────────────────────────

class _AddMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _AddMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 24, color: _C.text),
            const SizedBox(width: 16),
            Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: _C.text,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Recording Bar ──────────────────────────────────────────────────────────

class _RecordingBar extends StatefulWidget {
  final VoidCallback onCancel;
  final void Function(String) onSend;

  const _RecordingBar({required this.onCancel, required this.onSend});

  @override
  State<_RecordingBar> createState() => _RecordingBarState();
}

class _RecordingBarState extends State<_RecordingBar>
    with SingleTickerProviderStateMixin {
  late Timer _timer;
  late AnimationController _waveController;
  int _seconds = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _seconds++);
    });
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _timer.cancel();
    _waveController.dispose();
    super.dispose();
  }

  String _formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      color: _C.bg,
      child: Container(
        height: 72,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: _C.accent,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Row(
          children: [
            // Cancel button
            GestureDetector(
              onTap: widget.onCancel,
              child: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close_rounded,
                  color: Colors.white,
                  size: 26,
                ),
              ),
            ),
            // Waveform + Timer
            Expanded(
              child: AnimatedBuilder(
                animation: _waveController,
                builder: (context, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildWaveform(),
                      const SizedBox(width: 10),
                      Text(
                        _formatTime(_seconds),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            // Send button
            GestureDetector(
              onTap: () =>
                  widget.onSend('Voice message (${_formatTime(_seconds)})'),
              child: Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_upward_rounded,
                  color: _C.accent,
                  size: 28,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWaveform() {
    final random = math.Random(42);
    const barCount = 16;
    return SizedBox(
      height: 32,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(barCount, (i) {
          final baseHeight = 4.0 + random.nextDouble() * 20;
          final animFactor = math
              .sin((_waveController.value * 2 * math.pi) + (i * 0.5))
              .abs();
          final height = 4.0 + (baseHeight - 4.0) * animFactor;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1.5),
            child: Container(
              width: 3,
              height: height,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─── Voice Mode Screen ──────────────────────────────────────────────────────

class _VoiceModeScreen extends StatefulWidget {
  final stt.SpeechToText speech;
  final FlutterTts tts;
  final bool speechAvailable;
  final String Function(String) getBotResponse;
  final void Function(String spokenText) onStop;

  const _VoiceModeScreen({
    required this.speech,
    required this.tts,
    required this.speechAvailable,
    required this.getBotResponse,
    required this.onStop,
  });

  @override
  State<_VoiceModeScreen> createState() => _VoiceModeScreenState();
}

class _VoiceModeScreenState extends State<_VoiceModeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _dotController;
  bool _isListening = false;
  bool _isSpeaking = false;
  bool _processing = false; // guard against double-processing
  String _spokenText = '';
  String _statusText = 'Tap the mic to speak';

  @override
  void initState() {
    super.initState();
    _dotController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    widget.tts.setCompletionHandler(() {
      if (!mounted) return;
      setState(() {
        _isSpeaking = false;
        _processing = false; // only now allow new input
      });
      // Auto-listen again after bot finishes speaking
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted && !_isSpeaking && !_isListening && !_processing) {
          _startListening();
        }
      });
    });

    // Auto-start listening
    _startListening();
  }

  void _startListening() {
    if (!widget.speechAvailable || _isSpeaking || _processing) return;
    setState(() {
      _isListening = true;
      _statusText = 'Listening...';
      _spokenText = '';
    });

    widget.speech.listen(
      onResult: (result) {
        if (!mounted || _processing) return;
        setState(() {
          _spokenText = result.recognizedWords;
          _statusText = _spokenText.isEmpty ? 'Listening...' : _spokenText;
        });
        if (result.finalResult && _spokenText.isNotEmpty) {
          _processInput(_spokenText);
        }
      },
      listenFor: const Duration(seconds: 30),
      pauseFor: const Duration(seconds: 3),
      listenOptions: stt.SpeechListenOptions(
        partialResults: true,
        cancelOnError: false,
        onDevice: false,
      ),
    );

    // Catch when speech stops without a finalResult
    widget.speech.statusListener = (status) {
      if (!mounted || _processing) return;
      if (status == 'done' || status == 'notListening') {
        final hadText = _spokenText.isNotEmpty;
        if (mounted) setState(() => _isListening = false);
        if (hadText) {
          _processInput(_spokenText);
        } else {
          // Stopped without saying anything — restart after a pause
          Future.delayed(const Duration(milliseconds: 600), () {
            if (mounted && !_isSpeaking && !_isListening && !_processing) {
              _startListening();
            }
          });
        }
      }
    };
  }

  /// Process spoken input exactly once, guarded by [_processing].
  void _processInput(String text) {
    if (_processing || text.trim().isEmpty) return;
    _processing = true;

    widget.speech.stop();
    setState(() {
      _isListening = false;
      _statusText = 'Thinking...';
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      if (!mounted) return;
      final response = widget.getBotResponse(text);
      setState(() {
        _isSpeaking = true;
        _statusText = response;
      });
      // Speak the response aloud
      final clean = response
          .replaceAll('•', '')
          .replaceAll('\n\n', '. ')
          .replaceAll('\n', '. ');
      widget.tts.speak(clean);
      // _processing stays true until TTS completion handler fires
    });
  }

  void _toggleMic() {
    if (_isSpeaking) {
      widget.tts.stop();
      setState(() {
        _isSpeaking = false;
        _processing = false;
        _statusText = 'Tap the mic to speak';
      });
      return;
    }
    if (_isListening) {
      widget.speech.stop();
      final text = _spokenText;
      setState(() {
        _isListening = false;
        _statusText = 'Tap the mic to speak';
      });
      if (text.isNotEmpty) _processInput(text);
    } else {
      _startListening();
    }
  }

  @override
  void dispose() {
    _dotController.dispose();
    widget.speech.stop();
    widget.tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Status area in the center
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_isListening)
                    const _PulsingMicIndicator()
                  else if (_isSpeaking)
                    const _StarburstIcon()
                  else
                    const Icon(
                      Icons.mic_none_rounded,
                      size: 48,
                      color: _C.muted,
                    ),
                  const SizedBox(height: 24),
                  Text(
                    _statusText,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: _isSpeaking ? 16 : 18,
                      fontWeight: FontWeight.w600,
                      color: _C.text,
                      height: 1.4,
                    ),
                    maxLines: 6,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ),
        // Bottom controls
        Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            0,
            24,
            MediaQuery.of(context).padding.bottom + 24,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Settings button
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.settings_outlined,
                  color: _C.text,
                  size: 26,
                ),
              ),
              // Mic button (tap to toggle listening)
              GestureDetector(
                onTap: _toggleMic,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: _isListening ? _C.accent : Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    _isListening ? Icons.mic_rounded : Icons.mic_none_rounded,
                    color: _isListening ? Colors.white : _C.text,
                    size: 26,
                  ),
                ),
              ),
              // Stop button
              GestureDetector(
                onTap: () {
                  widget.speech.stop();
                  widget.tts.stop();
                  widget.onStop(_spokenText);
                },
                child: Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: _C.text,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedBuilder(
                        animation: _dotController,
                        builder: (context, child) {
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(3, (i) {
                              final delay = i * 0.25;
                              final t = ((_dotController.value - delay) % 1.0)
                                  .clamp(0.0, 1.0);
                              final opacity = (math.sin(
                                t * math.pi,
                              )).clamp(0.3, 1.0);
                              return Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: Container(
                                  width: 7,
                                  height: 7,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(
                                      alpha: opacity,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              );
                            }),
                          );
                        },
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'Stop',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Pulsing Mic Indicator ──────────────────────────────────────────────────

class _PulsingMicIndicator extends StatefulWidget {
  const _PulsingMicIndicator();

  @override
  State<_PulsingMicIndicator> createState() => _PulsingMicIndicatorState();
}

class _PulsingMicIndicatorState extends State<_PulsingMicIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final scale = 1.0 + _controller.value * 0.3;
        return Transform.scale(
          scale: scale,
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: _C.accent.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.mic_rounded, size: 32, color: _C.accent),
          ),
        );
      },
    );
  }
}
