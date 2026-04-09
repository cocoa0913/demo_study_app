import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/models.dart';

class TaehyungEpisode1Screen extends StatefulWidget {
  const TaehyungEpisode1Screen({super.key});

  @override
  State<TaehyungEpisode1Screen> createState() =>
      _TaehyungEpisode1ScreenState();
}

class _TaehyungEpisode1ScreenState extends State<TaehyungEpisode1Screen>
    with SingleTickerProviderStateMixin {
  static const _otherName = '태형';
  final List<StoryStep> _revealed = [];
  int _nextIndex = 0;
  bool _quizActive = false;
  Set<int> _eliminated = {};

  late final AnimationController _flashController;
  late final Animation<double> _flashAnim;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _flashController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
    _flashAnim = CurvedAnimation(
      parent: _flashController,
      curve: Curves.easeOut,
    );
    // Reveal the first message immediately so the screen isn't empty.
    _revealNext();
  }

  @override
  void dispose() {
    _flashController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onTap() {
    if (_quizActive) return;
    if (_nextIndex >= taehyungEp1Story.length) return;
    _revealNext();
  }

  void _revealNext() {
    final step = taehyungEp1Story[_nextIndex];
    setState(() {
      _revealed.add(step);
      _nextIndex++;
      if (step is QuizStep) {
        _quizActive = true;
        _eliminated = {};
      }
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 200,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _onAnswer(QuizStep quiz, int index) {
    if (index == quiz.correctIndex) {
      setState(() {
        _quizActive = false;
      });
      // Reveal next message after a tiny delay so the user reads "정답"
      Future.delayed(const Duration(milliseconds: 250), () {
        if (mounted && _nextIndex < taehyungEp1Story.length) {
          _revealNext();
        }
      });
    } else {
      setState(() {
        _eliminated.add(index);
      });
      _flashController.forward(from: 0).then((_) => _flashController.reverse());
    }
  }

  bool get _isFinished =>
      !_quizActive && _nextIndex >= taehyungEp1Story.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEAE2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C5CE7),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Text(
                '태',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _otherName,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  '온라인',
                  style: TextStyle(fontSize: 11, color: Colors.white70),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _onTap,
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 16,
              ),
              itemCount: _revealed.length + 1,
              itemBuilder: (context, index) {
                if (index == _revealed.length) {
                  return _BottomHint(
                    quizActive: _quizActive,
                    finished: _isFinished,
                  );
                }
                final step = _revealed[index];
                if (step is MessageStep) {
                  return _MessageBubble(text: step.text);
                } else if (step is QuizStep) {
                  return _QuizCard(
                    quiz: step,
                    eliminated: _eliminated,
                    enabled: _quizActive,
                    onAnswer: (i) => _onAnswer(step, i),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          // Red flash overlay on wrong answer
          IgnorePointer(
            child: AnimatedBuilder(
              animation: _flashAnim,
              builder: (context, _) {
                return Container(
                  color: Colors.red.withValues(alpha: 0.35 * _flashAnim.value),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final String text;
  const _MessageBubble({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, right: 60),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: Color(0xFF6C5CE7),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              '태',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 14.5,
                  height: 1.4,
                  color: Color(0xFF1A1A2E),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizCard extends StatelessWidget {
  final QuizStep quiz;
  final Set<int> eliminated;
  final bool enabled;
  final ValueChanged<int> onAnswer;

  const _QuizCard({
    required this.quiz,
    required this.eliminated,
    required this.enabled,
    required this.onAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6C5CE7), Color(0xFF8A7BFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C5CE7).withValues(alpha: 0.3),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.quiz_outlined, color: Colors.white, size: 20),
              SizedBox(width: 6),
              Text(
                'QUIZ — 다음 내용을 보려면',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            quiz.question,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(quiz.options.length, (i) {
            final removed = eliminated.contains(i);
            return AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              child: removed
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          onTap: enabled ? () => onAnswer(i) : null,
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF6C5CE7)
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    String.fromCharCode(65 + i),
                                    style: const TextStyle(
                                      color: Color(0xFF6C5CE7),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    quiz.options[i],
                                    style: const TextStyle(
                                      color: Color(0xFF1A1A2E),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
            );
          }),
        ],
      ),
    );
  }
}

class _BottomHint extends StatelessWidget {
  final bool quizActive;
  final bool finished;
  const _BottomHint({required this.quizActive, required this.finished});

  @override
  Widget build(BuildContext context) {
    String text;
    IconData icon;
    if (finished) {
      text = '에피소드가 끝났어요. 다음 화는 곧 공개됩니다 ✨';
      icon = Icons.celebration_outlined;
    } else if (quizActive) {
      text = '문제를 맞혀야 다음 메시지가 도착해요';
      icon = Icons.lock_outline;
    } else {
      text = '화면을 탭하면 다음 메시지가 도착해요';
      icon = Icons.touch_app_outlined;
    }
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 24),
      child: Center(
        child: Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 14, color: Colors.black54),
              const SizedBox(width: 6),
              Text(
                text,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
