import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/models.dart';

class FooEpisode1Screen extends StatefulWidget {
  const FooEpisode1Screen({super.key});

  @override
  State<FooEpisode1Screen> createState() => _FooEpisode1ScreenState();
}

class _FooEpisode1ScreenState extends State<FooEpisode1Screen>
    with SingleTickerProviderStateMixin {
  bool _cut2Unlocked = false;
  bool _quizOpen = false;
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
  }

  @override
  void dispose() {
    _flashController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _openQuiz() {
    setState(() {
      _quizOpen = true;
      _eliminated = {};
    });
  }

  void _onAnswer(int index) {
    if (index == fooEp1Quiz.correctIndex) {
      setState(() {
        _quizOpen = false;
        _cut2Unlocked = true;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOut,
        );
      });
    } else {
      setState(() {
        _eliminated.add(index);
      });
      _flashController.forward(from: 0).then((_) => _flashController.reverse());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00B894),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'EP.01  패킷의 여행',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                // CUT 1
                _CutLabel(text: 'CUT 01'),
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.4),
                        blurRadius: 16,
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/images/cut1.png',
                    fit: BoxFit.fitWidth,
                    width: double.infinity,
                  ),
                ),
                if (!_cut2Unlocked) _LockedCut2Section(onTapButton: _openQuiz),
                if (_cut2Unlocked) ...[
                  const _CutLabel(text: 'CUT 02'),
                  Container(
                    margin: const EdgeInsets.fromLTRB(16, 8, 16, 30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00B894).withValues(alpha: 0.4),
                          blurRadius: 24,
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      'assets/images/cut2.png',
                      fit: BoxFit.fitWidth,
                      width: double.infinity,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: Color(0xFF00B894),
                            size: 16,
                          ),
                          SizedBox(width: 6),
                          Text(
                            '에피소드 완료! 다음 화는 곧 공개됩니다',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          // Quiz overlay
          if (_quizOpen)
            _QuizOverlay(
              quiz: fooEp1Quiz,
              eliminated: _eliminated,
              onClose: () => setState(() => _quizOpen = false),
              onAnswer: _onAnswer,
            ),
          // Red flash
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

class _CutLabel extends StatelessWidget {
  final String text;
  const _CutLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, left: 20, right: 20),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 16,
            decoration: BoxDecoration(
              color: const Color(0xFF00B894),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _LockedCut2Section extends StatelessWidget {
  final VoidCallback onTapButton;
  const _LockedCut2Section({required this.onTapButton});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.15),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFF00B894).withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.lock_outline,
                color: Color(0xFF00B894),
                size: 32,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              '다음 컷이 잠겨있어요',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              '문제를 맞히면 CUT 02 가 공개됩니다',
              style: TextStyle(
                color: Colors.white60,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00B894),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                onPressed: onTapButton,
                icon: const Icon(Icons.quiz_outlined),
                label: const Text(
                  '문제 풀고 CUT 02 열기',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizOverlay extends StatelessWidget {
  final QuizStep quiz;
  final Set<int> eliminated;
  final VoidCallback onClose;
  final ValueChanged<int> onAnswer;

  const _QuizOverlay({
    required this.quiz,
    required this.eliminated,
    required this.onClose,
    required this.onAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ColoredBox(
        color: Colors.black.withValues(alpha: 0.7),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00B894)
                              .withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'NETWORK QUIZ',
                          style: TextStyle(
                            color: Color(0xFF00B894),
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: onClose,
                        icon: const Icon(Icons.close, size: 20),
                        color: Colors.black45,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    quiz.question,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      height: 1.4,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 18),
                  ...List.generate(quiz.options.length, (i) {
                    final removed = eliminated.contains(i);
                    return AnimatedSize(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOut,
                      child: removed
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Material(
                                color: const Color(0xFFF7F7FB),
                                borderRadius: BorderRadius.circular(12),
                                child: InkWell(
                                  onTap: () => onAnswer(i),
                                  borderRadius: BorderRadius.circular(12),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 14,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 26,
                                          height: 26,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF00B894)
                                                .withValues(alpha: 0.12),
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            String.fromCharCode(65 + i),
                                            style: const TextStyle(
                                              color: Color(0xFF00B894),
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13,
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
                  const SizedBox(height: 4),
                  Row(
                    children: const [
                      Icon(
                        Icons.info_outline,
                        size: 14,
                        color: Colors.black38,
                      ),
                      SizedBox(width: 6),
                      Text(
                        '틀리면 그 보기는 사라져요',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.black45,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
