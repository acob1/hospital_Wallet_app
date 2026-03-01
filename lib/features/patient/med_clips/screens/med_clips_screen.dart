import 'package:flutter/material.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';
import 'package:video_player/video_player.dart';

class MedClipsScreen extends StatefulWidget {
  final bool isVisible;
  const MedClipsScreen({super.key, this.isVisible = false});

  @override
  State<MedClipsScreen> createState() => _MedClipsScreenState();
}

class _MedClipsScreenState extends State<MedClipsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tab;

  static const _tabs = ['For You', 'Following', 'Trending'];
  static const _keys = ['foryou', 'following', 'trending'];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  List<MedClip> _clipsFor(int index) =>
      mockMedClips.where((c) => c.category == _keys[index]).toList();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Stack(
        children: [
          // ── Tab content (full-screen behind tabs) ──
          Positioned.fill(
            child: TabBarView(
              controller: _tab,
              children: List.generate(_tabs.length, (i) {
                final clips = _clipsFor(i);
                if (clips.isEmpty) {
                  return const Center(
                    child: Text(
                      'No clips yet',
                      style: TextStyle(color: Colors.white54, fontSize: 15),
                    ),
                  );
                }
                return _ClipPageView(
                  clips: clips,
                  isVisible: widget.isVisible,
                );
              }),
            ),
          ),

          // ── Floating TikTok-style tab bar ──
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.only(top: 4),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.6),
                    Colors.transparent,
                  ],
                ),
              ),
              child: TabBar(
                controller: _tab,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white54,
                labelStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                indicatorColor: Colors.white,
                indicatorSize: TabBarIndicatorSize.label,
                indicatorWeight: 3,
                dividerColor: Colors.transparent,
                tabAlignment: TabAlignment.center,
                isScrollable: true,
                labelPadding: const EdgeInsets.symmetric(horizontal: 16),
                tabs: _tabs.map((t) => Tab(text: t)).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Vertical swipe page view (TikTok-style) ────────────────────────────────

class _ClipPageView extends StatefulWidget {
  final List<MedClip> clips;
  final bool isVisible;
  const _ClipPageView({required this.clips, required this.isVisible});

  @override
  State<_ClipPageView> createState() => _ClipPageViewState();
}

class _ClipPageViewState extends State<_ClipPageView> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.vertical,
      itemCount: widget.clips.length,
      onPageChanged: (i) => setState(() => _currentPage = i),
      itemBuilder: (context, i) => _ClipCard(
        clip: widget.clips[i],
        isActive: i == _currentPage && widget.isVisible,
      ),
    );
  }
}

// ─── Single full-screen clip card with video ─────────────────────────────────

class _ClipCard extends StatefulWidget {
  final MedClip clip;
  final bool isActive;

  const _ClipCard({required this.clip, required this.isActive});

  @override
  State<_ClipCard> createState() => _ClipCardState();
}

class _ClipCardState extends State<_ClipCard> {
  VideoPlayerController? _vpc;
  bool _initialized = false;
  bool _paused = false;

  bool _liked = false;
  bool _saved = false;

  int get _likeCount => widget.clip.likes + (_liked ? 1 : 0);

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    if (widget.clip.videoUrl.isEmpty) return;
    final controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.clip.videoUrl),
    );
    _vpc = controller;
    try {
      await controller.initialize();
      controller.setLooping(true);
      if (mounted) setState(() => _initialized = true);
    } catch (e) {
      debugPrint('Video init error: $e');
    }
  }

  @override
  void didUpdateWidget(covariant _ClipCard old) {
    super.didUpdateWidget(old);
    if (_vpc == null || !_initialized) return;
    if (widget.isActive && !_paused) {
      _vpc!.play();
    } else {
      _vpc!.pause();
    }
  }

  @override
  void dispose() {
    _vpc?.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (_vpc == null || !_initialized) return;
    setState(() {
      _paused = !_paused;
      _paused ? _vpc!.pause() : _vpc!.play();
    });
  }

  // ── Comments bottom sheet ──
  void _showCommentsSheet(BuildContext context) {
    final mockComments = <Map<String, String>>[
      {
        'name': 'Dr. Sarah',
        'avatar': 'S',
        'text': 'Great explanation! Very helpful for patients.',
        'time': '2h',
      },
      {
        'name': 'HealthFan99',
        'avatar': 'H',
        'text': 'I learned so much from this clip 🙌',
        'time': '4h',
      },
      {
        'name': 'MedStudent',
        'avatar': 'M',
        'text': 'Can you do a follow-up on this topic?',
        'time': '6h',
      },
      {
        'name': 'Nurse_Joy',
        'avatar': 'N',
        'text': 'Sharing this with my team!',
        'time': '8h',
      },
      {
        'name': 'PatientCare',
        'avatar': 'P',
        'text': 'This is exactly what I needed to understand my condition.',
        'time': '1d',
      },
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final controller = TextEditingController();
            return Container(
              height: MediaQuery.of(context).size.height * 0.65,
              decoration: const BoxDecoration(
                color: Color(0xFF1E1E1E),
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Column(
                children: [
                  // Drag handle + title
                  Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 8),
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white30,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Text(
                    '${mockComments.length} comments',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Divider(color: Colors.white12, height: 20),

                  // Comments list
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: mockComments.length,
                      itemBuilder: (context, i) {
                        final c = mockComments[i];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 16,
                                backgroundColor: Colors.white24,
                                child: Text(
                                  c['avatar']!,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          c['name']!,
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          c['time']!,
                                          style: const TextStyle(
                                            color: Colors.white38,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      c['text']!,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(top: 8),
                                child: Icon(
                                  Icons.favorite_border,
                                  color: Colors.white38,
                                  size: 16,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  // Input field
                  Container(
                    padding: EdgeInsets.only(
                      left: 16,
                      right: 8,
                      top: 8,
                      bottom: MediaQuery.of(context).viewInsets.bottom + 12,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: Colors.white12)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: controller,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Add a comment…',
                              hintStyle: const TextStyle(color: Colors.white38),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: Colors.white12,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: () {
                            final text = controller.text.trim();
                            if (text.isEmpty) return;
                            setSheetState(() {
                              mockComments.insert(0, {
                                'name': 'You',
                                'avatar': 'Y',
                                'text': text,
                                'time': 'now',
                              });
                            });
                            controller.clear();
                          },
                          icon: const Icon(
                            Icons.send_rounded,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ── Share bottom sheet ──
  void _showShareSheet(BuildContext context) {
    const shareOptions = [
      {'icon': Icons.link, 'label': 'Copy Link', 'msg': 'Link copied!'},
      {'icon': Icons.chat, 'label': 'WhatsApp', 'msg': 'Opening WhatsApp…'},
      {'icon': Icons.message, 'label': 'Message', 'msg': 'Opening Messages…'},
      {
        'icon': Icons.camera_alt,
        'label': 'Instagram',
        'msg': 'Opening Instagram…',
      },
      {'icon': Icons.alternate_email, 'label': 'X', 'msg': 'Opening X…'},
      {'icon': Icons.more_horiz, 'label': 'More', 'msg': 'Opening share menu…'},
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          padding: const EdgeInsets.only(top: 10, bottom: 24),
          decoration: const BoxDecoration(
            color: Color(0xFF1E1E1E),
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white30,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Share to',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 20,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: shareOptions.map((opt) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(opt['msg'] as String),
                            duration: const Duration(seconds: 1),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      child: SizedBox(
                        width: 72,
                        child: Column(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: const BoxDecoration(
                                color: Colors.white12,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                opt['icon'] as IconData,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              opt['label'] as String,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _togglePlayPause,
      child: Container(
        color: Colors.black,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ── Video / placeholder ──
            if (_initialized && _vpc != null)
              Center(
                child: AspectRatio(
                  aspectRatio: _vpc!.value.aspectRatio,
                  child: VideoPlayer(_vpc!),
                ),
              )
            else
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.clip.emoji,
                      style: const TextStyle(fontSize: 60),
                    ),
                    const SizedBox(height: 16),
                    const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white38,
                      ),
                    ),
                  ],
                ),
              ),

            // ── Pause icon overlay ──
            if (_paused && _initialized)
              Center(
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),

            // Bottom gradient
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.5, 1.0],
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.9),
                    ],
                  ),
                ),
              ),
            ),

            // ── Right-side action buttons ──
            Positioned(
              right: 12,
              bottom: 140,
              child: Column(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white24,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      widget.clip.docAv,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _ActionBtn(
                    icon: _liked ? Icons.favorite : Icons.favorite_border,
                    iconColor: _liked ? Colors.red : Colors.white,
                    label: _formatCount(_likeCount),
                    onTap: () => setState(() => _liked = !_liked),
                  ),
                  const SizedBox(height: 18),
                  _ActionBtn(
                    icon: Icons.chat_bubble_outline,
                    label: _formatCount(widget.clip.comments),
                    onTap: () => _showCommentsSheet(context),
                  ),
                  const SizedBox(height: 18),
                  _ActionBtn(
                    icon: _saved ? Icons.bookmark : Icons.bookmark_border,
                    iconColor: _saved ? Colors.yellow : Colors.white,
                    label: _saved ? 'Saved' : 'Save',
                    onTap: () => setState(() => _saved = !_saved),
                  ),
                  const SizedBox(height: 18),
                  _ActionBtn(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onTap: () => _showShareSheet(context),
                  ),
                ],
              ),
            ),

            // ── Bottom info ──
            Positioned(
              left: 16,
              right: 72,
              bottom: 40,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(
                        widget.clip.docName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white70),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'Follow',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.clip.docSpec,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.clip.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.music_note,
                        color: Colors.white70,
                        size: 14,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Original sound – ${widget.clip.docName}',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ── Video progress bar ──
            if (_initialized && _vpc != null)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: VideoProgressIndicator(
                  _vpc!,
                  allowScrubbing: true,
                  colors: const VideoProgressColors(
                    playedColor: Colors.white,
                    bufferedColor: Colors.white24,
                    backgroundColor: Colors.white10,
                  ),
                  padding: EdgeInsets.zero,
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _formatCount(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return '$n';
  }
}

// ─── Action Button ───────────────────────────────────────────────────────────

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Color? iconColor;

  const _ActionBtn({
    required this.icon,
    required this.label,
    this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: iconColor ?? Colors.white, size: 28),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
